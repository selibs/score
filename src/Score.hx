package;

#if macro
import haxe.io.Path;
import haxe.macro.Compiler;
import haxe.macro.Context;
import sys.FileSystem;
import sys.io.File;

using StringTools;
#end

class Score {
	#if macro
	static var out:String;
	static var hxcpp:String;
	static var kore:String;

	public static function make() {
		#if (display_details != 1)
		Context.onAfterGenerate(kmake);
		#end
	}

	static function kmake() {
		out = norm(Compiler.getOutput());
		if (!Path.isAbsolute(out))
			out = norm(Path.join([Sys.getCwd(), out]));

		hxcpp = norm(findHxcpp());
		kore = norm(findKore());

		var cwd = Sys.getCwd();

		try {
			prepareKoreProjectDirs();
			makeBridge();

			var lib = buildHxcppLibrary();
			makeKfile(lib);

			Sys.setCwd(out);
			var code = Sys.command(kore + "/make", ["--compile"]);
			Sys.setCwd(cwd);

			assert(code == 0, "Kore make failed");
		} catch (e:Dynamic) {
			Sys.setCwd(cwd);
			Context.fatalError(Std.string(e), Context.currentPos());
		}
	}

	static function prepareKoreProjectDirs() {
		mkdirs(Path.join([out, "generated"]));
		mkdirs(Path.join([out, "shaders"]));
		mkdirs(Path.join([out, "deployment"]));

		var keepme = Path.join([out, "shaders", "keepme.txt"]);
		if (!FileSystem.exists(keepme))
			File.saveContent(keepme, "Keep this directory for Kong.\n");
	}

	static function makeBridge() {
		var generated = Path.join([out, "generated"]);

		// File.saveContent(Path.join([generated, "haxe_kore_bridge.h"]), bridgeHeader());
		// File.saveContent(Path.join([generated, "haxe_kore_bridge.cpp"]), bridgeSource());
		// copyRawApiHeader(generated);
		// File.saveContent(Path.join([generated, "kickstart.c"]), kickstartSource());
	}

	static function copyRawApiHeader(generated:String) {
		var api = Path.join([Sys.getCwd(), "src", "kore", "c", "haxe_kore_api.h"]);
		if (FileSystem.exists(api) && !FileSystem.isDirectory(api))
			File.saveContent(Path.join([generated, "haxe_kore_api.h"]), File.getContent(api));
	}

	static function buildHxcppLibrary():String {
		var outputs = norm(Path.join([out, "generated", "hxcpp-link-outputs.txt"]));
		if (FileSystem.exists(outputs))
			FileSystem.deleteFile(outputs);

		var cwd = Sys.getCwd();
		Sys.setCwd(out);

		var args = ["run", "hxcpp", "Build.xml"];

		for (define in hxcppBuildDefines())
			args.push(define);

		args.push("-Dstatic_link");
		args.push("-DHXCPP_LINK_OUTPUTS=generated/hxcpp-link-outputs.txt");

		if (Context.defined("debug"))
			args.push("-Ddebug");

		var code = Sys.command("haxelib", args);
		Sys.setCwd(cwd);

		assert(code == 0, "hxcpp static library build failed");

		var lib = libraryFromOutputs(outputs);
		if (lib != null)
			return lib;

		return newestLibrary();
	}

	static function libraryFromOutputs(path:String):String {
		if (!FileSystem.exists(path))
			return null;

		for (line in File.getContent(path).split("\n")) {
			line = line.trim();
			if (line == "")
				continue;

			var eq = line.indexOf("=");
			var value = eq >= 0 ? line.substr(eq + 1).trim() : line;
			value = norm(value);

			if (value.toLowerCase().endsWith(".lib") && FileSystem.exists(value))
				return value;
		}

		return null;
	}

	static function newestLibrary():String {
		var libs:Array<String> = [];
		collectLibraries(out, libs);

		assert(libs.length > 0, "Failed to find hxcpp static library under " + out);

		libs.sort((a, b) -> {
			var at = FileSystem.stat(a).mtime.getTime();
			var bt = FileSystem.stat(b).mtime.getTime();
			return at < bt ? 1 : at > bt ? -1 : 0;
		});

		return libs[0];
	}

	static function collectLibraries(path:String, libs:Array<String>) {
		path = norm(path);

		if (!FileSystem.exists(path))
			return;

		if (!FileSystem.isDirectory(path)) {
			if (path.toLowerCase().endsWith(".lib"))
				libs.push(path);
			return;
		}

		for (name in FileSystem.readDirectory(path))
			collectLibraries(Path.join([path, name]), libs);
	}

	static function makeKfile(lib:String) {
		var buf = new StringBuf();
		var libNoExt = Path.withoutExtension(relToOut(lib));

		buf.add('const project = new Project("haxe");\n\n');
		buf.add('project.addFile("generated/kickstart.c");\n');
		buf.add('project.addFile("generated/haxe_kore_bridge.cpp");\n\n');
		buf.add('await project.addProject("${js(kore)}");\n');
		buf.add('project.addKongDir("shaders");\n');
		buf.add('project.setDebugDir("deployment");\n\n');
		buf.add('project.addIncludeDir("generated");\n');
		buf.add('project.addIncludeDir("include");\n');
		buf.add('project.addIncludeDir("${js(hxcpp + "/include")}");\n');
		emitHxcppDefines(buf);
		buf.add('project.addLib("${js(libNoExt)}");\n\n');
		buf.add('project.flatten();\n');
		buf.add('resolve(project);\n');

		File.saveContent(Path.join([out, "kfile.js"]), buf.toString());
	}

	static function emitHxcppDefines(buf:StringBuf) {
		buf.add('project.addDefine("HX_WINDOWS");\n');
		buf.add('project.addDefine("STATIC_LINK");\n');

		for (define in hxcppArchitectureDefines())
			buf.add('project.addDefine("${js(define)}");\n');

		buf.add('project.addDefine("HXCPP_VISIT_ALLOCS");\n');

		if (optionValue("hxcpp_smart_strings") == "1")
			buf.add('project.addDefine("HX_SMART_STRINGS");\n');

		var apiLevel = optionValue("hxcpp_api_level");
		if (apiLevel == null)
			apiLevel = "430";
		buf.add('project.addDefine("HXCPP_API_LEVEL=${js(apiLevel)}");\n');

		buf.add('project.addDefine("_CRT_SECURE_NO_DEPRECATE");\n');
		buf.add('project.addDefine("_ALLOW_MSC_VER_MISMATCH");\n');
		buf.add('project.addDefine("_ALLOW_ITERATOR_DEBUG_LEVEL_MISMATCH");\n');
		buf.add('project.addDefine("HX_WIN_MAIN");\n');
		buf.add('project.addDefine("HX_DECLARE_MAIN");\n');
		buf.add('project.addDefine("HX_UNDEFINE_H");\n');
	}

	static function hxcppBuildDefines():Array<String> {
		var defines = new Array<String>();

		switch (Sys.systemName()) {
			case "Windows":
				defines.push("-Dwindows");
			case "Linux":
				defines.push("-Dlinux");
			case "Mac":
				defines.push("-Dmac");
			default:
		}

		for (define in hxcppArchitectureDefines())
			defines.push("-D" + define);

		return defines;
	}

	static function hxcppArchitectureDefines():Array<String> {
		var defines = new Array<String>();

		if (optionValue("HXCPP_ARM64") == "1") {
			defines.push("HXCPP_ARM64");
			defines.push("HXCPP_M64");
		} else if (optionValue("HXCPP_M64") == "1") {
			defines.push("HXCPP_M64");
		} else if (optionValue("HXCPP_M32") == "1") {
			defines.push("HXCPP_M32");
		}

		return defines;
	}

	static function optionValue(name:String):String {
		var optPath = Path.join([out, "Options.txt"]);

		if (!FileSystem.exists(optPath) || FileSystem.isDirectory(optPath))
			return null;

		for (line in File.getContent(optPath).split("\n")) {
			line = line.trim();

			var eq = line.indexOf("=");
			if (eq <= 0)
				continue;

			if (line.substr(0, eq).trim() == name)
				return line.substr(eq + 1).trim();
		}

		return null;
	}

	static function bridgeHeader():String {
		return '#ifndef HAXE_KORE_BRIDGE_H\n'
			+ '#define HAXE_KORE_BRIDGE_H\n\n'
			+ '#include <hxcpp.h>\n\n'
			+ '#ifdef __cplusplus\n'
			+ 'extern "C" {\n'
			+ '#endif\n\n'
			+ 'typedef struct haxe_kore_gpu_device haxe_kore_gpu_device;\n'
			+ 'typedef struct haxe_kore_gpu_command_list haxe_kore_gpu_command_list;\n'
			+ 'typedef struct haxe_kore_gpu_texture haxe_kore_gpu_texture;\n\n'
			+ 'int haxe_kore_init(const char *name, int width, int height);\n'
			+ 'void haxe_kore_start(void);\n\n'
			+ 'haxe_kore_gpu_device *haxe_kore_gpu_device_create(void);\n'
			+ 'haxe_kore_gpu_texture *haxe_kore_gpu_device_get_framebuffer(haxe_kore_gpu_device *device);\n'
			+ 'haxe_kore_gpu_command_list *haxe_kore_gpu_device_create_command_list(haxe_kore_gpu_device *device, int type);\n'
			+ 'void haxe_kore_gpu_device_execute_command_list(haxe_kore_gpu_device *device, haxe_kore_gpu_command_list *list);\n\n'
			+ 'void haxe_kore_kong_init(haxe_kore_gpu_device *device);\n\n'
			+
			'void haxe_kore_gpu_command_list_begin_framebuffer_clear_pass(haxe_kore_gpu_command_list *list, haxe_kore_gpu_texture *framebuffer, float r, float g, float b, float a);\n'
			+ 'void haxe_kore_gpu_command_list_end_render_pass(haxe_kore_gpu_command_list *list);\n'
			+ 'void haxe_kore_gpu_command_list_present(haxe_kore_gpu_command_list *list);\n\n'
			+ '#ifdef __cplusplus\n'
			+ '}\n\n'
			+ 'void haxe_kore_set_update_callback(Dynamic callback);\n'
			+ '#endif\n\n'
			+ '#endif\n';
	}

	static function findKore():String {
		var p = Context.definedValue("KORE_PATH");

		if (p == null)
			p = Path.join([Sys.getCwd(), "Kore"]);

		assert(FileSystem.exists(p), "Failed to find Kore at " + p);

		return p;
	}

	static function findHxcpp():String {
		var p = Context.definedValue("HXCPP_PATH");

		if (p == null) {
			var optPath = Path.join([out, "Options.txt"]);

			if (FileSystem.exists(optPath) && !FileSystem.isDirectory(optPath)) {
				for (line in File.getContent(optPath).split("\n")) {
					line = line.trim();

					var parts = line.split("=");

					if (parts.length == 2 && parts[0].trim() == "hxcpp") {
						p = parts[1].trim();
						break;
					}
				}
			}
		}

		assert(p != null, "Failed to find hxcpp");

		return p;
	}

	static function mkdirs(path:String) {
		path = norm(path);

		if (path == "" || FileSystem.exists(path))
			return;

		var parent = norm(Path.directory(path));

		if (parent != null && parent != "" && parent != path && !FileSystem.exists(parent))
			mkdirs(parent);

		FileSystem.createDirectory(path);
	}

	static function relToOut(path:String):String {
		path = norm(path);

		var prefix = out;

		if (!prefix.endsWith("/"))
			prefix += "/";

		return path.startsWith(prefix) ? path.substr(prefix.length) : makeRelative(out, path);
	}

	static function makeRelative(from:String, to:String):String {
		from = norm(from);
		to = norm(to);

		var fromParts = from.split("/");
		var toParts = to.split("/");

		if (fromParts.length == 0 || toParts.length == 0)
			return to;

		if (fromParts[0].toLowerCase() != toParts[0].toLowerCase())
			return to;

		var common = 0;
		var maxCommon = fromParts.length < toParts.length ? fromParts.length : toParts.length;

		while (common < maxCommon && fromParts[common].toLowerCase() == toParts[common].toLowerCase())
			common++;

		var parts:Array<String> = [];

		for (_ in common...fromParts.length)
			parts.push("..");

		for (i in common...toParts.length)
			parts.push(toParts[i]);

		return parts.length == 0 ? "." : parts.join("/");
	}

	static inline function norm(p:String):String {
		return p == null ? null : Path.normalize(p.trim()).split("\\").join("/");
	}

	static inline function js(s:String):String {
		return s == null ? "" : s.replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", "").replace("\n", "\\n");
	}

	static function assert(cond:Bool, message:String) {
		if (!cond)
			Context.fatalError(message, Context.currentPos());
	}
	#end
}

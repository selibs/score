package s.core;

@:include("kore3/window.h")
@:native("kore_framebuffer_parameters")
@:cpp.struct extern class $FramebufferParameters {
	@:native("vertical_sync") var verticalSync:Bool;
	@:native("color_bits") var colorBits:Int;
	@:native("depth_bits") var depthBits:Int;
	@:native("stencil_bits") var stencilBits:Int;
	@:native("samples_per_pixel") var samplesPerPixel:Int;
}

@:include("kore3/window.h")
@:native("kore_window_mode")
@:native.prefix("KORE_WINDOW_MODE_")
@:cpp.enum extern class $WindowMode {
	var WINDOW;
	var FULLSCREEN;
	var EXCLUSIVE_FULLSCREEN;
}

@:include("kore3/window.h")
@:native("kore_window_feature")
@:native.prefix("KORE_WINDOW_FEATURE_")
@:cpp.enum extern class $WindowFeature {
	@:native("RESIZEABLE")
	var RESIZABLE = 1;
	var MINIMIZABLE = 2;
	var MAXIMIZABLE = 4;
	var BORDERLESS = 8;
	var ONTOP = 16;
}

@:include("kore3/window.h")
@:native("kore_window_parameters")
@:cpp.struct extern class $WindowParameters {
	public var title:String;
	public var x:Int;
	public var y:Int;
	public var width:Int;
	public var height:Int;
	@:native("display_index") public var displayIndex:Int;
	public var visible:Bool;
	@:native("window_features") public var windowFeatures:Int;
	public var mode:WindowMode;
}

@:include("kore3/window.h")
@:cpp.api extern abstract Window(Int) {
	public static var count(get, never):Int;

	private static inline function get_count():Int
		return @cpp kore_count_windows();

	public static inline function setDefaultWindowOptions(win:WindowParameters)
		@cpp kore_window_options_set_defaults(@addr win);

	public static inline function setDefaultFramebufferOptions(frame:FramebufferParameters)
		@cpp kore_framebuffer_options_set_defaults(@addr frame);

	public static inline function create(win:cpp.RawPointer<WindowParameters>, frame:cpp.RawPointer<FramebufferParameters>):Window
		return new Window(@cpp kore_window_create(win, frame));

	public static inline function fromId(id:Int):Window
		return new Window(id);

	public var x(get, never):Int;
	public var y(get, never):Int;
	public var width(get, never):Int;
	public var height(get, never):Int;
	public var display(get, never):Int;
	public var mode(get, never):WindowMode;
	public var vsynced(get, never):Bool;
	public var title(never, set):String;

	private inline function new(id:Int)
		this = id;

	// public inline function onResize(callback:(x:Int, y:Int) -> Void)
	// 	untyped __cpp__("kore_window_set_resize_callback({0}, &[callback](int x, int y, void *data) {callback(x, y)}, (void*)(intptr_t){0})", this, callback);
	// public inline function onPPIChange(callback:(ppi:Int) -> Void)
	// 	untyped __cpp__("kore_window_set_ppi_changed_callback({0}, &[callback](int ppi, void *data) {callback(ppi)}, (void*)(intptr_t){0})", this, callback);
	// public inline function onClose(callback:() -> Bool)
	// 	untyped __cpp__("kore_window_set_close_callback({0}, &[callback](void *data) {callback()}, (void*)(intptr_t){0})", this, callback);
	public inline function resize(width:Int, height:Int)
		@cpp kore_window_resize(this, width, height);

	public inline function move(x:Int, y:Int)
		@cpp kore_window_move(this, x, y);

	public inline function changeMode(mode:WindowMode)
		@cpp kore_window_change_mode(this, mode);

	public inline function changeFeatures(features:WindowFeature)
		@cpp kore_window_change_features(this, features);

	public inline function changeFramebuffer(frame:FramebufferParameters)
		@cpp kore_window_change_framebuffer(this, @addr frame);

	public inline function show()
		@cpp kore_window_show(this);

	public inline function hide()
		@cpp kore_window_hide(this);

	public inline function destroy()
		@cpp kore_window_destroy(this);

	private inline function get_x():Int
		return @cpp kore_window_x(this);

	private inline function get_y():Int
		return @cpp kore_window_y(this);

	private inline function get_width():Int
		return @cpp kore_window_width(this);

	private inline function get_height():Int
		return @cpp kore_window_height(this);

	private inline function get_display():Int
		return @cpp kore_window_display(this);

	private inline function get_mode():WindowMode
		return @cpp kore_window_mode(this);

	private inline function get_vsynced():Bool
		return @cpp kore_window_vsynced(this);

	private inline function set_title(value:String):String {
		@cpp kore_window_set_title(this, @ccs value);
		return value;
	}
}

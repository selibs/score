package s.core;

@:include("kore3/error.h")
@:cpp.api extern class Error {
	public static inline function affirm(condition:Bool):Void
		@cpp kore_affirm(condition);

	public static inline function affirmMessage(condition:Bool, message:String):Void
		untyped __cpp__("kore_affirm_message({0}, \"%s\", {1}.utf8_str())", condition, message);

	public static inline function fail():Void
		@cpp kore_error();

	public static inline function message(message:String):Void
		untyped __cpp__("kore_error_message(\"%s\", {0}.utf8_str())", message);
}

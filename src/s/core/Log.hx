package s.core;

@:include("kore3/log.h")
@:native("kore_log_level")
@:native.prefix("KORE_LOG_LEVEL_")
@:cpp.enum extern class $LogLevel {
	var INFO;
	var WARNING;
	var ERROR;
}

@:include("kore3/log.h")
@:cpp.api extern class Log {
	public static inline function write(level:LogLevel, message:String):Void
		untyped __cpp__("kore_log({0}, \"%s\", {1}.utf8_str())", level, message);

	public static inline function info(message:String):Void
		write(LogLevel.INFO, message);

	public static inline function warning(message:String):Void
		write(LogLevel.WARNING, message);

	public static inline function error(message:String):Void
		write(LogLevel.ERROR, message);
}

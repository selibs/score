package s.core;

import s.core.Window.FramebufferParameters;
import s.core.Window.WindowParameters;

@:include("kore3/system.h")
@:cpp.api extern class System {
	public static var systemId(get, never):String;
	public static var language(get, never):String;
	public static var waitingForLogin(get, never):Bool;
	public static var applicationName(get, set):String;
	public static var time(get, never):Float;
	public static var timestamp(get, never):cpp.UInt64;
	public static var width(get, never):Int;
	public static var height(get, never):Int;
	public static var autoSafeZone(get, never):Bool;
	public static var frequency(get, never):Float;
	public static var safeZone(get, set):Float;
	public static var cpuCores(get, never):Int;
	public static var hardwareThreads(get, never):Int;
	public static var debuggerAttached(get, never):Bool;

	private static inline function get_systemId():String
		return @str @cpp kore_system_id();

	private static inline function get_language():String
		return @str @cpp kore_language();

	private static inline function get_waitingForLogin():Bool
		return @cpp kore_waiting_for_login();

	private static inline function get_applicationName():String
		return @str @cpp kore_application_name();

	private static inline function set_applicationName(value:String):String {
		@cpp kore_set_application_name(@ccs value);
		return value;
	}

	private static inline function get_time():Float
		return @cpp kore_time();

	private static inline function get_timestamp():cpp.UInt64
		return @cpp kore_timestamp();

	private static inline function get_width():Int
		return @cpp kore_width();

	private static inline function get_height():Int
		return @cpp kore_height();

	private static inline function get_autoSafeZone():Bool
		return @cpp kore_automatic_safe_zone();

	private static inline function get_frequency():Float
		return @cpp kore_frequency();

	private static inline function get_safeZone():Float
		return @cpp kore_safe_zone();

	private static inline function set_safeZone(value:Float):Float {
		@cpp kore_set_safe_zone(value);
		return value;
	}

	private static inline function get_cpuCores():Int
		return @cpp kore_cpu_cores();

	private static inline function get_hardwareThreads():Int
		return @cpp kore_hardware_threads();

	private static inline function get_debuggerAttached():Bool
		return @cpp kore_debugger_attached();

	public static inline function init(name:String, width:Int, height:Int, win:cpp.RawPointer<WindowParameters>, frame:cpp.RawPointer<FramebufferParameters>):Window
		return Window.fromId(@cpp kore_init(@ccs name, width, height, win, frame));

	public static inline function start()
		@cpp kore_start();

	public static inline function stop()
		@cpp kore_stop();

	public static inline function login()
		@cpp kore_login();

	public static inline function allowUserChange()
		@cpp kore_allow_user_change();

	public static inline function disallowUserChange()
		@cpp kore_disallow_user_change();

	public static inline function unlockAchievement(id:Int)
		@cpp kore_unlock_achievement(id);

	public static inline function loadUrl(url:String)
		@cpp kore_load_url(@ccs url);

	public static inline function vibrate(milliseconds:Int)
		@cpp kore_vibrate(milliseconds);

	public static inline function setKeepScreenOn(on:Bool)
		@cpp kore_set_keep_screen_on(on);

	public static inline function copyToClipboard(text:String)
		@cpp kore_copy_to_clipboard(@ccs text);

	public static inline function debugBreak()
		@cpp kore_debug_break();

	public static inline function markerStart(name:String, color:cpp.UInt32)
		@cpp kore_marker_start(@ccs name, color);

	public static inline function markerEnd(name:String)
		@cpp kore_marker_end(@ccs name);

	public static inline function livePPStart()
		@cpp kore_LivePP_start();

	public static inline function livePPStop()
		@cpp kore_LivePP_stop();
}

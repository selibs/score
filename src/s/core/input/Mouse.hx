package s.core.input;

@:include("kore3/input/mouse.h")
@:cpp.api extern class Mouse {
	public static inline final LEFT = 0;
	public static inline final RIGHT = 1;
	public static inline final MIDDLE = 2;
	public static inline final EXTRA1 = 3;
	public static inline final EXTRA2 = 4;

	public static var canLock(get, never):Bool;
	public static var locked(get, never):Bool;

	public static inline function setPressCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_mouse_set_press_callback((void (*)(int, int, int, int, void *)){0}, {1})", callback, data);

	public static inline function setReleaseCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_mouse_set_release_callback((void (*)(int, int, int, int, void *)){0}, {1})", callback, data);

	public static inline function setMoveCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_mouse_set_move_callback((void (*)(int, int, int, int, int, void *)){0}, {1})", callback, data);

	public static inline function setScrollCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_mouse_set_scroll_callback((void (*)(int, int, void *)){0}, {1})", callback, data);

	public static inline function setEnterWindowCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_mouse_set_enter_window_callback((void (*)(int, void *)){0}, {1})", callback, data);

	public static inline function setLeaveWindowCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_mouse_set_leave_window_callback((void (*)(int, void *)){0}, {1})", callback, data);

	private static inline function get_canLock():Bool
		return @cpp kore_mouse_can_lock();

	private static inline function get_locked():Bool
		return @cpp kore_mouse_is_locked();

	public static inline function lock(window:Int):Void
		@cpp kore_mouse_lock(window);

	public static inline function unlock():Void
		@cpp kore_mouse_unlock();

	public static inline function setCursor(cursor:Int):Void
		@cpp kore_mouse_set_cursor(cursor);

	public static inline function show():Void
		@cpp kore_mouse_show();

	public static inline function hide():Void
		@cpp kore_mouse_hide();

	public static inline function setPosition(window:Int, x:Int, y:Int):Void
		@cpp kore_mouse_set_position(window, x, y);

	public static inline function getPosition(window:Int, x:cpp.RawPointer<Int>, y:cpp.RawPointer<Int>):Void
		@cpp kore_mouse_get_position(window, x, y);
}

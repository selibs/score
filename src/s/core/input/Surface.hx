package s.core.input;

@:include("kore3/input/surface.h")
@:cpp.api extern class Surface {
	public static inline function setTouchStartCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_surface_set_touch_start_callback((void (*)(int, int, int)){0})", callback);

	public static inline function setMoveCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_surface_set_move_callback((void (*)(int, int, int)){0})", callback);

	public static inline function setTouchEndCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_surface_set_touch_end_callback((void (*)(int, int, int)){0})", callback);
}

package s.core.input;

@:include("kore3/input/pen.h")
@:cpp.api extern class Pen {
	public static inline function setPressCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_pen_set_press_callback((void (*)(int, int, int, float)){0})", callback);

	public static inline function setMoveCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_pen_set_move_callback((void (*)(int, int, int, float)){0})", callback);

	public static inline function setReleaseCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_pen_set_release_callback((void (*)(int, int, int, float)){0})", callback);
}

@:include("kore3/input/pen.h")
@:cpp.api extern class Eraser {
	public static inline function setPressCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_eraser_set_press_callback((void (*)(int, int, int, float)){0})", callback);

	public static inline function setMoveCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_eraser_set_move_callback((void (*)(int, int, int, float)){0})", callback);

	public static inline function setReleaseCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_eraser_set_release_callback((void (*)(int, int, int, float)){0})", callback);
}

package s.core.input;

@:include("kore3/input/rotation.h")
@:cpp.api extern class Rotation {
	public static inline function setCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_rotation_set_callback((void (*)(float, float, float)){0})", callback);
}

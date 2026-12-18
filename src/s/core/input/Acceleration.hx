package s.core.input;

@:include("kore3/input/acceleration.h")
@:cpp.api extern class Acceleration {
	public static inline function setCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_acceleration_set_callback((void (*)(float, float, float)){0})", callback);
}

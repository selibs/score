package s.core.math;

@:include("kore3/math/random.h")
@:cpp.api extern class Random {
	public static inline function init(seed:cpp.Int64):Void
		@cpp kore_random_init(seed);

	public static inline function get():cpp.Int64
		return @cpp kore_random_get();

	public static inline function getMax(max:cpp.Int64):cpp.Int64
		return @cpp kore_random_get_max(max);

	public static inline function getIn(min:cpp.Int64, max:cpp.Int64):cpp.Int64
		return @cpp kore_random_get_in(min, max);
}

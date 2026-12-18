package s.core.math;

@:include("kore3/math/core.h")
@:cpp.api extern class Core {
	public static inline final PI:Float = 3.141592654;
	public static inline final TAU:Float = 6.283185307;

	public static inline function cot(x:Float):Float
		return @cpp kore_cot(x);

	public static inline function round(value:Float):Float
		return @cpp kore_round(value);

	public static inline function abs(value:Float):Float
		return @cpp kore_abs(value);

	public static inline function min(a:Float, b:Float):Float
		return @cpp kore_min(a, b);

	public static inline function max(a:Float, b:Float):Float
		return @cpp kore_max(a, b);

	public static inline function mini(a:Int, b:Int):Int
		return @cpp kore_mini(a, b);

	public static inline function maxi(a:Int, b:Int):Int
		return @cpp kore_maxi(a, b);

	public static inline function clamp(value:Float, minValue:Float, maxValue:Float):Float
		return @cpp kore_clamp(value, minValue, maxValue);
}

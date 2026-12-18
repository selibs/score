package s.core.util;

@:include("kore3/util/align.h")
@:cpp.api extern class Align {
	public static inline function pow2(value:Int, pow2Alignment:Int):Int
		return @cpp align_pow2(value, pow2Alignment);
}

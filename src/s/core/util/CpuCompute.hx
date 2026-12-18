package s.core.util;

import s.core.math.Vector.Float2;
import s.core.math.Vector.Float4;
import s.core.math.Vector.Int2;
import s.core.math.Vector.UInt2;
import s.core.math.Vector.UInt3;
import s.core.simd.Types.Float32x4;
import s.core.simd.Types.Int32x4;
import s.core.simd.Types.UInt32x4;
import s.core.util.CpuComputeTypes.Float2x4;
import s.core.util.CpuComputeTypes.Float4x4;
import s.core.util.CpuComputeTypes.Int2x4;
import s.core.util.CpuComputeTypes.UInt2x4;
import s.core.util.CpuComputeTypes.UInt3x4;

@:include("kore3/util/cpucompute.h")
@:cpp.api extern class CpuCompute {
	public static inline function createFloat4(value0:Float, value1:Float, value2:Float, value3:Float):Float4
		return @cpp kore_cpu_compute_create_float4(value0, value1, value2, value3);

	public static inline function sinF1X4(value:Float32x4):Float32x4
		return @cpp kore_cpu_compute_sin_f1_x4(value);

	public static inline function lengthF2X4(value:Float2x4):Float32x4
		return @cpp kore_cpu_compute_length_f2_x4(value);

	public static inline function int2U2X4(value:UInt2x4):Int2x4
		return @cpp kore_cpu_compute_int2_u2_x4(value);

	public static inline function createFloat2I2X4(value:Int2x4):Float2x4
		return @cpp kore_cpu_compute_create_float2_i2_x4(value);

	public static inline function createFloatU1X4(value:UInt32x4):Float32x4
		return @cpp kore_cpu_compute_create_float_u1_x4(value);

	public static inline function createFloat4F1F1F1F1X4(value0:Float32x4, value1:Float32x4, value2:Float32x4, value3:Float32x4):Float4x4
		return @cpp kore_cpu_compute_create_float4_f1_f1_f1_f1_x4(value0, value1, value2, value3);

	public static inline function subI2I1X4(value0:Int2x4, value1:Int32x4):Int2x4
		return @cpp kore_cpu_compute_sub_i2_i1_x4(value0, value1);

	public static inline function divF2F1X4(value0:Float2x4, value1:Float32x4):Float2x4
		return @cpp kore_cpu_compute_div_f2_f1_x4(value0, value1);

	public static inline function addU1U1X4(value0:UInt32x4, value1:UInt32x4):UInt32x4
		return @cpp kore_cpu_compute_add_u1_u1_x4(value0, value1);

	public static inline function multF1F1X4(value0:Float32x4, value1:Float32x4):Float32x4
		return @cpp kore_cpu_compute_mult_f1_f1_x4(value0, value1);

	public static inline function addF1F1X4(value0:Float32x4, value1:Float32x4):Float32x4
		return @cpp kore_cpu_compute_add_f1_f1_x4(value0, value1);

	public static inline function subF1F1X4(value0:Float32x4, value1:Float32x4):Float32x4
		return @cpp kore_cpu_compute_sub_f1_f1_x4(value0, value1);

	public static inline function multU1I1X4(value0:UInt32x4, value1:Int32x4):Int32x4
		return @cpp kore_cpu_compute_mult_u1_i1_x4(value0, value1);

	public static inline function addU1I1X4(value0:UInt32x4, value1:Int32x4):Int32x4
		return @cpp kore_cpu_compute_add_u1_i1_x4(value0, value1);

	public static inline function swizzleXYU3X4(value:UInt3x4):UInt2x4
		return @cpp kore_cpu_compute_swizzle_xy_u3_x4(value);

	public static inline function swizzleXU2X4(value:UInt2x4):UInt32x4
		return @cpp kore_cpu_compute_swizzle_x_u2_x4(value);

	public static inline function swizzleYU2X4(value:UInt2x4):UInt32x4
		return @cpp kore_cpu_compute_swizzle_y_u2_x4(value);

	public static inline function swizzleXU3X4(value:UInt3x4):UInt32x4
		return @cpp kore_cpu_compute_swizzle_x_u3_x4(value);

	public static inline function swizzleYU3X4(value:UInt3x4):UInt32x4
		return @cpp kore_cpu_compute_swizzle_y_u3_x4(value);

	public static inline function sinF1X1(value:Float):Float
		return @cpp kore_cpu_compute_sin_f1_x1(value);

	public static inline function lengthF2X1(value:Float2):Float
		return @cpp kore_cpu_compute_length_f2_x1(value);

	public static inline function int2U2X1(value:UInt2):Int2
		return @cpp kore_cpu_compute_int2_u2_x1(value);

	public static inline function createFloat2I2X1(value:Int2):Float2
		return @cpp kore_cpu_compute_create_float2_i2_x1(value);

	public static inline function createFloatU1X1(value:cpp.UInt32):Float
		return @cpp kore_cpu_compute_create_float_u1_x1(value);

	public static inline function createFloat4F1F1F1F1X1(value0:Float, value1:Float, value2:Float, value3:Float):Float4
		return @cpp kore_cpu_compute_create_float4_f1_f1_f1_f1_x1(value0, value1, value2, value3);

	public static inline function subI2I1X1(value0:Int2, value1:Int):Int2
		return @cpp kore_cpu_compute_sub_i2_i1_x1(value0, value1);

	public static inline function divF2F1X1(value0:Float2, value1:Float):Float2
		return @cpp kore_cpu_compute_div_f2_f1_x1(value0, value1);

	public static inline function addU1U1X1(value0:cpp.UInt32, value1:cpp.UInt32):cpp.UInt32
		return @cpp kore_cpu_compute_add_u1_u1_x1(value0, value1);

	public static inline function multF1F1X1(value0:Float, value1:Float):Float
		return @cpp kore_cpu_compute_mult_f1_f1_x1(value0, value1);

	public static inline function addF1F1X1(value0:Float, value1:Float):Float
		return @cpp kore_cpu_compute_add_f1_f1_x1(value0, value1);

	public static inline function subF1F1X1(value0:Float, value1:Float):Float
		return @cpp kore_cpu_compute_sub_f1_f1_x1(value0, value1);

	public static inline function multU1I1X1(value0:cpp.UInt32, value1:Int):Int
		return @cpp kore_cpu_compute_mult_u1_i1_x1(value0, value1);

	public static inline function addU1I1X1(value0:cpp.UInt32, value1:Int):Int
		return @cpp kore_cpu_compute_add_u1_i1_x1(value0, value1);

	public static inline function swizzleXYU3X1(value:UInt3):UInt2
		return @cpp kore_cpu_compute_swizzle_xy_u3_x1(value);

	public static inline function swizzleXU2X1(value:UInt2):cpp.UInt32
		return @cpp kore_cpu_compute_swizzle_x_u2_x1(value);

	public static inline function swizzleYU2X1(value:UInt2):cpp.UInt32
		return @cpp kore_cpu_compute_swizzle_y_u2_x1(value);

	public static inline function swizzleXU3X1(value:UInt3):cpp.UInt32
		return @cpp kore_cpu_compute_swizzle_x_u3_x1(value);

	public static inline function swizzleYU3X1(value:UInt3):cpp.UInt32
		return @cpp kore_cpu_compute_swizzle_y_u3_x1(value);
}

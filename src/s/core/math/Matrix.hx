package s.core.math;

import s.core.math.Vector.Float3;
import s.core.math.Vector.Float4;

@:include("kore3/math/matrix.h")
@:native("kore_matrix3x3")
@:cpp.struct extern class $Matrix3x3 {
	public inline function get(x:Int, y:Int):Float
		return @cpp kore_matrix3x3_get(@addr this, x, y);

	public inline function set(x:Int, y:Int, value:Float):Void
		@cpp kore_matrix3x3_set(@addr this, x, y, value);

	public inline function transpose():Void
		@cpp kore_matrix3x3_transpose(@addr this);

	public inline function multiply(other:Matrix3x3):Matrix3x3
		return @cpp kore_matrix3x3_multiply(@addr this, @addr other);

	public inline function multiplyVector(value:Float3):Float3
		return @cpp kore_matrix3x3_multiply_vector(@addr this, value);
}

@:include("kore3/math/matrix.h")
@:forward
extern abstract Matrix3x3($Matrix3x3) {
	public inline function new()
		this = untyped __cpp__("kore_matrix3x3{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Matrix3x3>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/matrix.h")
@:cpp.api extern class Matrix3x3Tools {
	public static inline function identity():Matrix3x3
		return @cpp kore_matrix3x3_identity();

	public static inline function rotationX(alpha:Float):Matrix3x3
		return @cpp kore_matrix3x3_rotation_x(alpha);

	public static inline function rotationY(alpha:Float):Matrix3x3
		return @cpp kore_matrix3x3_rotation_y(alpha);

	public static inline function rotationZ(alpha:Float):Matrix3x3
		return @cpp kore_matrix3x3_rotation_z(alpha);

	public static inline function translation(x:Float, y:Float):Matrix3x3
		return @cpp kore_matrix3x3_translation(x, y);

	public static inline function scale(x:Float, y:Float, z:Float):Matrix3x3
		return @cpp kore_matrix3x3_scale(x, y, z);
}

@:include("kore3/math/matrix.h")
@:native("kore_matrix4x4")
@:cpp.struct extern class $Matrix4x4 {
	public inline function get(x:Int, y:Int):Float
		return @cpp kore_matrix4x4_get(@addr this, x, y);

	public inline function set(x:Int, y:Int, value:Float):Void
		@cpp kore_matrix4x4_set(@addr this, x, y, value);

	public inline function transpose():Void
		@cpp kore_matrix4x4_transpose(@addr this);

	public inline function multiply(other:Matrix4x4):Matrix4x4
		return @cpp kore_matrix4x4_multiply(@addr this, @addr other);

	public inline function multiplyVector(value:Float4):Float4
		return @cpp kore_matrix4x4_multiply_vector(@addr this, value);
}

@:include("kore3/math/matrix.h")
@:forward
extern abstract Matrix4x4($Matrix4x4) {
	public inline function new()
		this = untyped __cpp__("kore_matrix4x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Matrix4x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/matrix.h")
@:cpp.api extern class Matrix4x4Tools {
	public static inline function identity():Matrix4x4
		return @cpp kore_matrix4x4_identity();

	public static inline function rotationX(alpha:Float):Matrix4x4
		return @cpp kore_matrix4x4_rotation_x(alpha);

	public static inline function rotationY(alpha:Float):Matrix4x4
		return @cpp kore_matrix4x4_rotation_y(alpha);

	public static inline function rotationZ(alpha:Float):Matrix4x4
		return @cpp kore_matrix4x4_rotation_z(alpha);

	public static inline function translation(x:Float, y:Float, z:Float):Matrix4x4
		return @cpp kore_matrix4x4_translation(x, y, z);

	public static inline function scale(x:Float, y:Float, z:Float):Matrix4x4
		return @cpp kore_matrix4x4_scale(x, y, z);
}

package s.core.util;

import s.core.simd.Types.Float32x4;
import s.core.simd.Types.Int32x4;
import s.core.simd.Types.UInt32x4;

@:include("kore3/util/cpucompute.h")
@:native("kore_float2x4")
@:cpp.struct extern class $Float2x4 {
	public var x:Float32x4;
	public var y:Float32x4;
}

@:include("kore3/util/cpucompute.h")
@:forward
extern abstract Float2x4($Float2x4) {
	public inline function new()
		this = untyped __cpp__("kore_float2x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Float2x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/util/cpucompute.h")
@:native("kore_float3x4")
@:cpp.struct extern class $Float3x4 {
	public var x:Float32x4;
	public var y:Float32x4;
	public var z:Float32x4;
}

@:include("kore3/util/cpucompute.h")
@:forward
extern abstract Float3x4($Float3x4) {
	public inline function new()
		this = untyped __cpp__("kore_float3x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Float3x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/util/cpucompute.h")
@:native("kore_float4x4")
@:cpp.struct extern class $Float4x4 {
	public var x:Float32x4;
	public var y:Float32x4;
	public var z:Float32x4;
	public var w:Float32x4;
}

@:include("kore3/util/cpucompute.h")
@:forward
extern abstract Float4x4($Float4x4) {
	public inline function new()
		this = untyped __cpp__("kore_float4x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Float4x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/util/cpucompute.h")
@:native("kore_int2x4")
@:cpp.struct extern class $Int2x4 {
	public var x:Int32x4;
	public var y:Int32x4;
}

@:include("kore3/util/cpucompute.h")
@:forward
extern abstract Int2x4($Int2x4) {
	public inline function new()
		this = untyped __cpp__("kore_int2x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Int2x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/util/cpucompute.h")
@:native("kore_uint2x4")
@:cpp.struct extern class $UInt2x4 {
	public var x:UInt32x4;
	public var y:UInt32x4;
}

@:include("kore3/util/cpucompute.h")
@:forward
extern abstract UInt2x4($UInt2x4) {
	public inline function new()
		this = untyped __cpp__("kore_uint2x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt2x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/util/cpucompute.h")
@:native("kore_uint3x4")
@:cpp.struct extern class $UInt3x4 {
	public var x:UInt32x4;
	public var y:UInt32x4;
	public var z:UInt32x4;
}

@:include("kore3/util/cpucompute.h")
@:forward
extern abstract UInt3x4($UInt3x4) {
	public inline function new()
		this = untyped __cpp__("kore_uint3x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt3x4>
		return cpp.RawPointer.addressOf(this);
}

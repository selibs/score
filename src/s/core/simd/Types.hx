package s.core.simd;

@:include("kore3/simd/types.h")
@:native("kore_float32x4")
@:cpp.struct extern class $Float32x4 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract Float32x4($Float32x4) {
	public inline function new()
		this = untyped __cpp__("kore_float32x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Float32x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_float32x4_mask")
@:cpp.struct extern class $Float32x4Mask {}

@:include("kore3/simd/types.h")
@:forward
extern abstract Float32x4Mask($Float32x4Mask) {
	public inline function new()
		this = untyped __cpp__("kore_float32x4_mask{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Float32x4Mask>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_int8x16")
@:cpp.struct extern class $Int8x16 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract Int8x16($Int8x16) {
	public inline function new()
		this = untyped __cpp__("kore_int8x16{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Int8x16>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_uint8x16")
@:cpp.struct extern class $UInt8x16 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract UInt8x16($UInt8x16) {
	public inline function new()
		this = untyped __cpp__("kore_uint8x16{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt8x16>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_int16x8")
@:cpp.struct extern class $Int16x8 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract Int16x8($Int16x8) {
	public inline function new()
		this = untyped __cpp__("kore_int16x8{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Int16x8>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_uint16x8")
@:cpp.struct extern class $UInt16x8 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract UInt16x8($UInt16x8) {
	public inline function new()
		this = untyped __cpp__("kore_uint16x8{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt16x8>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_int32x4")
@:cpp.struct extern class $Int32x4 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract Int32x4($Int32x4) {
	public inline function new()
		this = untyped __cpp__("kore_int32x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Int32x4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/simd/types.h")
@:native("kore_uint32x4")
@:cpp.struct extern class $UInt32x4 {}

@:include("kore3/simd/types.h")
@:forward
extern abstract UInt32x4($UInt32x4) {
	public inline function new()
		this = untyped __cpp__("kore_uint32x4{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt32x4>
		return cpp.RawPointer.addressOf(this);
}

package s.core.math;

@:include("kore3/math/vector.h")
@:native("kore_float2")
@:cpp.struct extern class $Float2 {
	public var x:Float;
	public var y:Float;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract Float2($Float2) {
	public inline function new()
		this = untyped __cpp__("kore_float2{}");

	@:from public static inline function fromStruct(value:{?x:Float, ?y:Float}):Float2 {
		var vector = new Float2();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Float2>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_float3")
@:cpp.struct extern class $Float3 {
	public var x:Float;
	public var y:Float;
	public var z:Float;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract Float3($Float3) {
	public inline function new()
		this = untyped __cpp__("kore_float3{}");

	@:from public static inline function fromStruct(value:{?x:Float, ?y:Float, ?z:Float}):Float3 {
		var vector = new Float3();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		if (value.z != null)
			vector.z = value.z;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Float3>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_float4")
@:cpp.struct extern class $Float4 {
	public var x:Float;
	public var y:Float;
	public var z:Float;
	public var w:Float;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract Float4($Float4) {
	public inline function new()
		this = untyped __cpp__("kore_float4{}");

	@:from public static inline function fromStruct(value:{?x:Float, ?y:Float, ?z:Float, ?w:Float}):Float4 {
		var vector = new Float4();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		if (value.z != null)
			vector.z = value.z;
		if (value.w != null)
			vector.w = value.w;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Float4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_int2")
@:cpp.struct extern class $Int2 {
	public var x:cpp.Int32;
	public var y:cpp.Int32;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract Int2($Int2) {
	public inline function new()
		this = untyped __cpp__("kore_int2{}");

	@:from public static inline function fromStruct(value:{?x:cpp.Int32, ?y:cpp.Int32}):Int2 {
		var vector = new Int2();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Int2>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_int3")
@:cpp.struct extern class $Int3 {
	public var x:cpp.Int32;
	public var y:cpp.Int32;
	public var z:cpp.Int32;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract Int3($Int3) {
	public inline function new()
		this = untyped __cpp__("kore_int3{}");

	@:from public static inline function fromStruct(value:{?x:cpp.Int32, ?y:cpp.Int32, ?z:cpp.Int32}):Int3 {
		var vector = new Int3();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		if (value.z != null)
			vector.z = value.z;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Int3>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_int4")
@:cpp.struct extern class $Int4 {
	public var x:cpp.Int32;
	public var y:cpp.Int32;
	public var z:cpp.Int32;
	public var w:cpp.Int32;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract Int4($Int4) {
	public inline function new()
		this = untyped __cpp__("kore_int4{}");

	@:from public static inline function fromStruct(value:{?x:cpp.Int32, ?y:cpp.Int32, ?z:cpp.Int32, ?w:cpp.Int32}):Int4 {
		var vector = new Int4();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		if (value.z != null)
			vector.z = value.z;
		if (value.w != null)
			vector.w = value.w;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Int4>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_uint2")
@:cpp.struct extern class $UInt2 {
	public var x:cpp.UInt32;
	public var y:cpp.UInt32;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract UInt2($UInt2) {
	public inline function new()
		this = untyped __cpp__("kore_uint2{}");

	@:from public static inline function fromStruct(value:{?x:cpp.UInt32, ?y:cpp.UInt32}):UInt2 {
		var vector = new UInt2();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt2>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_uint3")
@:cpp.struct extern class $UInt3 {
	public var x:cpp.UInt32;
	public var y:cpp.UInt32;
	public var z:cpp.UInt32;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract UInt3($UInt3) {
	public inline function new()
		this = untyped __cpp__("kore_uint3{}");

	@:from public static inline function fromStruct(value:{?x:cpp.UInt32, ?y:cpp.UInt32, ?z:cpp.UInt32}):UInt3 {
		var vector = new UInt3();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		if (value.z != null)
			vector.z = value.z;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt3>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/math/vector.h")
@:native("kore_uint4")
@:cpp.struct extern class $UInt4 {
	public var x:cpp.UInt32;
	public var y:cpp.UInt32;
	public var z:cpp.UInt32;
	public var w:cpp.UInt32;
}

@:include("kore3/math/vector.h")
@:forward
extern abstract UInt4($UInt4) {
	public inline function new()
		this = untyped __cpp__("kore_uint4{}");

	@:from public static inline function fromStruct(value:{?x:cpp.UInt32, ?y:cpp.UInt32, ?z:cpp.UInt32, ?w:cpp.UInt32}):UInt4 {
		var vector = new UInt4();
		if (value.x != null)
			vector.x = value.x;
		if (value.y != null)
			vector.y = value.y;
		if (value.z != null)
			vector.z = value.z;
		if (value.w != null)
			vector.w = value.w;
		return vector;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$UInt4>
		return cpp.RawPointer.addressOf(this);
}

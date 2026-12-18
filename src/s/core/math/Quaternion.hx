package s.core.math;

@:include("kore3/math/quaternion.h")
@:native("kore_quaternion")
@:cpp.struct extern class $Quaternion {
	public var x:Float;
	public var y:Float;
	public var z:Float;
	public var w:Float;
}

@:include("kore3/math/quaternion.h")
@:forward
extern abstract Quaternion($Quaternion) {
	public inline function new()
		this = untyped __cpp__("kore_quaternion{}");

	@:from public static inline function fromStruct(value:{?x:Float, ?y:Float, ?z:Float, ?w:Float}):Quaternion {
		var q = new Quaternion();
		if (value.x != null)
			q.x = value.x;
		if (value.y != null)
			q.y = value.y;
		if (value.z != null)
			q.z = value.z;
		if (value.w != null)
			q.w = value.w;
		return q;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$Quaternion>
		return cpp.RawPointer.addressOf(this);
}

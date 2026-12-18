package s.core.gpu;

@:include("kore3/gpu/raytracing.h")
@:native("kore_gpu_raytracing_volume")
@:cpp.struct extern class $RaytracingVolume {}

@:include("kore3/gpu/raytracing.h")
@:cpp.api extern abstract RaytracingVolume($RaytracingVolume) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_raytracing_volume{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$RaytracingVolume>
		return cpp.RawPointer.addressOf(this);

	public inline function destroy():Void
		@cpp kore_gpu_raytracing_volume_destroy(@addr this);
}

@:include("kore3/gpu/raytracing.h")
@:native("kore_gpu_raytracing_hierarchy")
@:cpp.struct extern class $RaytracingHierarchy {}

@:include("kore3/gpu/raytracing.h")
@:cpp.api extern abstract RaytracingHierarchy($RaytracingHierarchy) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_raytracing_hierarchy{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$RaytracingHierarchy>
		return cpp.RawPointer.addressOf(this);

	public inline function destroy():Void
		@cpp kore_gpu_raytracing_hierarchy_destroy(@addr this);
}

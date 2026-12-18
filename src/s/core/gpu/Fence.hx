package s.core.gpu;

@:include("kore3/gpu/fence.h")
@:native("kore_gpu_fence")
@:cpp.struct extern class $Fence {}

@:include("kore3/gpu/fence.h")
@:cpp.api extern abstract Fence($Fence) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_fence{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Fence>
		return cpp.RawPointer.addressOf(this);

	public inline function destroy():Void
		@cpp kore_gpu_fence_destroy(@addr this);
}

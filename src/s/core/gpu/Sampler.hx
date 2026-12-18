package s.core.gpu;

@:include("kore3/gpu/sampler.h")
@:native("kore_gpu_sampler")
@:cpp.struct extern class $Sampler {}

@:include("kore3/gpu/sampler.h")
@:cpp.api extern abstract Sampler($Sampler) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_sampler{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Sampler>
		return cpp.RawPointer.addressOf(this);

	public inline function setName(name:String):Void
		@cpp kore_gpu_sampler_set_name(@addr this, @ccs name);

	public inline function destroy():Void
		@cpp kore_gpu_sampler_destroy(@addr this);
}

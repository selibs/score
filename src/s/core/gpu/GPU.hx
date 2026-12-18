package s.core.gpu;

@:include("kore3/gpu/gpu.h")
@:cpp.api extern class GPU {
	public static inline function init(api:API):Void
		@cpp kore_gpu_init(api);
}

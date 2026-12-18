package s.core.gpu;

@:include("kore3/gpu/buffer.h")
@:native("kore_gpu_buffer")
@:cpp.struct extern class $Buffer {}

@:include("kore3/gpu/buffer.h")
@:cpp.api extern abstract Buffer($Buffer) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_buffer{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Buffer>
		return cpp.RawPointer.addressOf(this);

	public inline function setName(name:String):Void
		@cpp kore_gpu_buffer_set_name(@addr this, @ccs name);

	public inline function destroy():Void
		@cpp kore_gpu_buffer_destroy(@addr this);

	public inline function tryToLockAll():cpp.RawPointer<cpp.Void>
		return @cpp kore_gpu_buffer_try_to_lock_all(@addr this);

	public inline function lockAll():cpp.RawPointer<cpp.Void>
		return @cpp kore_gpu_buffer_lock_all(@addr this);

	public inline function tryToLock(offset:cpp.UInt64, size:cpp.UInt64):cpp.RawPointer<cpp.Void>
		return @cpp kore_gpu_buffer_try_to_lock(@addr this, offset, size);

	public inline function lock(offset:cpp.UInt64, size:cpp.UInt64):cpp.RawPointer<cpp.Void>
		return @cpp kore_gpu_buffer_lock(@addr this, offset, size);

	public inline function unlock():Void
		@cpp kore_gpu_buffer_unlock(@addr this);
}

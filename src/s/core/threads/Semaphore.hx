package s.core.threads;

@:include("kore3/threads/semaphore.h")
@:native("kore_semaphore")
@:cpp.struct extern class $Semaphore {}

@:include("kore3/threads/semaphore.h")
@:cpp.api extern abstract Semaphore($Semaphore) {
	public inline function new()
		this = untyped __cpp__("kore_semaphore{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Semaphore>
		return cpp.RawPointer.addressOf(this);

	public inline function init(current:Int, max:Int):Void
		@cpp kore_semaphore_init(@addr this, current, max);

	public inline function destroy():Void
		@cpp kore_semaphore_destroy(@addr this);

	public inline function release(count:Int):Void
		@cpp kore_semaphore_release(@addr this, count);

	public inline function acquire():Void
		@cpp kore_semaphore_acquire(@addr this);

	public inline function tryToAcquire(timeout:Float):Bool
		return @cpp kore_semaphore_try_to_acquire(@addr this, timeout);
}

package s.core.threads;

@:include("kore3/threads/mutex.h")
@:native("kore_mutex")
@:cpp.struct extern class $Mutex {}

@:include("kore3/threads/mutex.h")
@:cpp.api extern abstract Mutex($Mutex) {
	public inline function new()
		this = untyped __cpp__("kore_mutex{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Mutex>
		return cpp.RawPointer.addressOf(this);

	public inline function init():Void
		@cpp kore_mutex_init(@addr this);

	public inline function destroy():Void
		@cpp kore_mutex_destroy(@addr this);

	public inline function lock():Void
		@cpp kore_mutex_lock(@addr this);

	public inline function tryToLock():Bool
		return @cpp kore_mutex_try_to_lock(@addr this);

	public inline function unlock():Void
		@cpp kore_mutex_unlock(@addr this);
}

@:include("kore3/threads/mutex.h")
@:native("kore_uber_mutex")
@:cpp.struct extern class $UberMutex {}

@:include("kore3/threads/mutex.h")
@:cpp.api extern abstract UberMutex($UberMutex) {
	public inline function new()
		this = untyped __cpp__("kore_uber_mutex{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$UberMutex>
		return cpp.RawPointer.addressOf(this);

	public inline function init(name:String):Bool
		return @cpp kore_uber_mutex_init(@addr this, @ccs name);

	public inline function destroy():Void
		@cpp kore_uber_mutex_destroy(@addr this);

	public inline function lock():Void
		@cpp kore_uber_mutex_lock(@addr this);

	public inline function unlock():Void
		@cpp kore_uber_mutex_unlock(@addr this);
}

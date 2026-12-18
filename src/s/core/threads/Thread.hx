package s.core.threads;

@:include("kore3/threads/thread.h")
@:native("kore_thread")
@:cpp.struct extern class $Thread {}

@:include("kore3/threads/thread.h")
@:cpp.api extern abstract Thread($Thread) {
	public inline function new()
		this = untyped __cpp__("kore_thread{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Thread>
		return cpp.RawPointer.addressOf(this);

	public static inline function initThreads():Void
		@cpp kore_threads_init();

	public static inline function quitThreads():Void
		@cpp kore_threads_quit();

	public inline function init(func:cpp.RawPointer<cpp.Void>, param:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_thread_init({0}, (void (*)(void *)){1}, {2})", toRawPointer(), func, param);

	public inline function waitAndDestroy():Void
		@cpp kore_thread_wait_and_destroy(@addr this);

	public inline function tryToDestroy():Bool
		return @cpp kore_thread_try_to_destroy(@addr this);

	public static inline function setName(name:String):Void
		@cpp kore_thread_set_name(@ccs name);

	public static inline function sleep(milliseconds:Int):Void
		@cpp kore_thread_sleep(milliseconds);
}

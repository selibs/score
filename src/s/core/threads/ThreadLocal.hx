package s.core.threads;

@:include("kore3/threads/threadlocal.h")
@:native("kore_thread_local")
@:cpp.struct extern class $ThreadLocal {}

@:include("kore3/threads/threadlocal.h")
@:cpp.api extern abstract ThreadLocal($ThreadLocal) {
	public inline function new()
		this = untyped __cpp__("kore_thread_local{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$ThreadLocal>
		return cpp.RawPointer.addressOf(this);

	public inline function init():Void
		@cpp kore_thread_local_init(@addr this);

	public inline function destroy():Void
		@cpp kore_thread_local_destroy(@addr this);

	public inline function get():cpp.RawPointer<cpp.Void>
		return @cpp kore_thread_local_get(@addr this);

	public inline function set(data:cpp.RawPointer<cpp.Void>):Void
		@cpp kore_thread_local_set(@addr this, data);
}

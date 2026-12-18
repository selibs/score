package s.core.threads;

@:include("kore3/threads/event.h")
@:native("kore_event")
@:cpp.struct extern class $Event {}

@:include("kore3/threads/event.h")
@:cpp.api extern abstract Event($Event) {
	public inline function new()
		this = untyped __cpp__("kore_event{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Event>
		return cpp.RawPointer.addressOf(this);

	public inline function init(autoClear:Bool):Void
		@cpp kore_event_init(@addr this, autoClear);

	public inline function destroy():Void
		@cpp kore_event_destroy(@addr this);

	public inline function signal():Void
		@cpp kore_event_signal(@addr this);

	public inline function wait():Void
		@cpp kore_event_wait(@addr this);

	public inline function tryToWait(timeout:Float):Bool
		return @cpp kore_event_try_to_wait(@addr this, timeout);

	public inline function reset():Void
		@cpp kore_event_reset(@addr this);
}

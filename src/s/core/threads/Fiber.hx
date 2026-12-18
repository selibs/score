package s.core.threads;

@:include("kore3/threads/fiber.h")
@:native("kore_fiber")
@:cpp.struct extern class $Fiber {}

@:include("kore3/threads/fiber.h")
@:cpp.api extern abstract Fiber($Fiber) {
	public inline function new()
		this = untyped __cpp__("kore_fiber{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Fiber>
		return cpp.RawPointer.addressOf(this);

	public inline function initCurrentThread():Void
		@cpp kore_fiber_init_current_thread(@addr this);

	public inline function init(func:cpp.RawPointer<cpp.Void>, param:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_fiber_init({0}, (void (*)(void *)){1}, {2})", toRawPointer(), func, param);

	public inline function destroy():Void
		@cpp kore_fiber_destroy(@addr this);

	public inline function switchTo():Void
		@cpp kore_fiber_switch(@addr this);
}

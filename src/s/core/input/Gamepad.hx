package s.core.input;

@:include("kore3/input/gamepad.h")
@:cpp.api extern class Gamepad {
	public static inline final MAX_COUNT = 12;

	public static inline function setConnectCallback(callback:cpp.RawPointer<cpp.Void>, userdata:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_gamepad_set_connect_callback((void (*)(int, void *)){0}, {1})", callback, userdata);

	public static inline function setDisconnectCallback(callback:cpp.RawPointer<cpp.Void>, userdata:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_gamepad_set_disconnect_callback((void (*)(int, void *)){0}, {1})", callback, userdata);

	public static inline function setAxisCallback(callback:cpp.RawPointer<cpp.Void>, userdata:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_gamepad_set_axis_callback((void (*)(int, int, float, void *)){0}, {1})", callback, userdata);

	public static inline function setButtonCallback(callback:cpp.RawPointer<cpp.Void>, userdata:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_gamepad_set_button_callback((void (*)(int, int, float, void *)){0}, {1})", callback, userdata);

	public static inline function vendor(gamepad:Int):String
		return @str @cpp kore_gamepad_vendor(gamepad);

	public static inline function productName(gamepad:Int):String
		return @str @cpp kore_gamepad_product_name(gamepad);

	public static inline function connected(gamepad:Int):Bool
		return @cpp kore_gamepad_connected(gamepad);

	public static inline function rumble(gamepad:Int, left:Float, right:Float):Void
		@cpp kore_gamepad_rumble(gamepad, left, right);
}

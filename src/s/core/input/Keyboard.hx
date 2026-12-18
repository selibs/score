package s.core.input;

@:include("kore3/input/keyboard.h")
@:cpp.api extern class Keyboard {
	public static inline final UNKNOWN = 0;
	public static inline final BACK = 1;
	public static inline final CANCEL = 3;
	public static inline final HELP = 6;
	public static inline final BACKSPACE = 8;
	public static inline final TAB = 9;
	public static inline final CLEAR = 12;
	public static inline final RETURN = 13;
	public static inline final SHIFT = 16;
	public static inline final CONTROL = 17;
	public static inline final ALT = 18;
	public static inline final PAUSE = 19;
	public static inline final CAPS_LOCK = 20;
	public static inline final KANA = 21;
	public static inline final HANGUL = 21;
	public static inline final EISU = 22;
	public static inline final JUNJA = 23;
	public static inline final FINAL = 24;
	public static inline final HANJA = 25;
	public static inline final KANJI = 25;
	public static inline final ESCAPE = 27;
	public static inline final CONVERT = 28;
	public static inline final NON_CONVERT = 29;
	public static inline final ACCEPT = 30;
	public static inline final MODE_CHANGE = 31;
	public static inline final SPACE = 32;
	public static inline final PAGE_UP = 33;
	public static inline final PAGE_DOWN = 34;
	public static inline final END = 35;
	public static inline final HOME = 36;
	public static inline final LEFT = 37;
	public static inline final UP = 38;
	public static inline final RIGHT = 39;
	public static inline final DOWN = 40;
	public static inline final SELECT = 41;
	public static inline final PRINT = 42;
	public static inline final EXECUTE = 43;
	public static inline final PRINT_SCREEN = 44;
	public static inline final INSERT = 45;
	public static inline final DELETE = 46;
	public static inline final NUMBER_0 = 48;
	public static inline final NUMBER_1 = 49;
	public static inline final NUMBER_2 = 50;
	public static inline final NUMBER_3 = 51;
	public static inline final NUMBER_4 = 52;
	public static inline final NUMBER_5 = 53;
	public static inline final NUMBER_6 = 54;
	public static inline final NUMBER_7 = 55;
	public static inline final NUMBER_8 = 56;
	public static inline final NUMBER_9 = 57;
	public static inline final A = 65;
	public static inline final B = 66;
	public static inline final C = 67;
	public static inline final D = 68;
	public static inline final E = 69;
	public static inline final F = 70;
	public static inline final G = 71;
	public static inline final H = 72;
	public static inline final I = 73;
	public static inline final J = 74;
	public static inline final K = 75;
	public static inline final L = 76;
	public static inline final M = 77;
	public static inline final N = 78;
	public static inline final O = 79;
	public static inline final P = 80;
	public static inline final Q = 81;
	public static inline final R = 82;
	public static inline final S = 83;
	public static inline final T = 84;
	public static inline final U = 85;
	public static inline final V = 86;
	public static inline final W = 87;
	public static inline final X = 88;
	public static inline final Y = 89;
	public static inline final Z = 90;
	public static inline final F1 = 112;
	public static inline final F2 = 113;
	public static inline final F3 = 114;
	public static inline final F4 = 115;
	public static inline final F5 = 116;
	public static inline final F6 = 117;
	public static inline final F7 = 118;
	public static inline final F8 = 119;
	public static inline final F9 = 120;
	public static inline final F10 = 121;
	public static inline final F11 = 122;
	public static inline final F12 = 123;
	public static inline final META = 224;
	public static inline final ALT_GR = 225;

	public static var active(get, never):Bool;

	public static inline function show():Void
		@cpp kore_keyboard_show();

	public static inline function hide():Void
		@cpp kore_keyboard_hide();

	private static inline function get_active():Bool
		return @cpp kore_keyboard_active();

	public static inline function setKeyDownCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_keyboard_set_key_down_callback((void (*)(int, void *)){0}, {1})", callback, data);

	public static inline function setKeyUpCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_keyboard_set_key_up_callback((void (*)(int, void *)){0}, {1})", callback, data);

	public static inline function setKeyPressCallback(callback:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_keyboard_set_key_press_callback((void (*)(unsigned, void *)){0}, {1})", callback, data);
}

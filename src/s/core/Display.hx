package s.core;

@:include("kore3/display.h")
@:native("kore_display_mode")
@:cpp.struct extern class $DisplayMode {
	public var x:Int;
	public var y:Int;
	public var width:Int;
	public var height:Int;
	@:native("pixels_per_inch") public var pixelsPerInch:Int;
	public var frequency:Int;
	@:native("bits_per_pixel") public var bitsPerPixel:Int;
}

@:include("kore3/display.h")
@:cpp.api extern class Display {
	public static var primary(get, never):Int;
	public static var count(get, never):Int;

	public static inline function init():Void
		@cpp kore_display_init();

	private static inline function get_primary():Int
		return @cpp kore_primary_display();

	private static inline function get_count():Int
		return @cpp kore_count_displays();

	public static inline function available(displayIndex:Int):Bool
		return @cpp kore_display_available(displayIndex);

	public static inline function name(displayIndex:Int):String
		return @str @cpp kore_display_name(displayIndex);

	public static inline function currentMode(displayIndex:Int):DisplayMode
		return @cpp kore_display_current_mode(displayIndex);

	public static inline function countAvailableModes(displayIndex:Int):Int
		return @cpp kore_display_count_available_modes(displayIndex);

	public static inline function availableMode(displayIndex:Int, modeIndex:Int):DisplayMode
		return @cpp kore_display_available_mode(displayIndex, modeIndex);
}

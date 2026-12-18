package s.core;

@:include("kore3/color.h")
@:cpp.api extern class Color {
	public static inline final BLACK:cpp.UInt32 = 0xff000000;
	public static inline final WHITE:cpp.UInt32 = 0xffffffff;
	public static inline final RED:cpp.UInt32 = 0xffff0000;
	public static inline final BLUE:cpp.UInt32 = 0xff0000ff;
	public static inline final GREEN:cpp.UInt32 = 0xff00ff00;
	public static inline final MAGENTA:cpp.UInt32 = 0xffff00ff;
	public static inline final YELLOW:cpp.UInt32 = 0xffffff00;
	public static inline final CYAN:cpp.UInt32 = 0xff00ffff;

	public static inline function components(color:cpp.UInt32, red:cpp.RawPointer<Float>, green:cpp.RawPointer<Float>, blue:cpp.RawPointer<Float>,
			alpha:cpp.RawPointer<Float>):Void
		@cpp kore_color_components(color, red, green, blue, alpha);
}

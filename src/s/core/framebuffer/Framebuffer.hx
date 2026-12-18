package s.core.framebuffer;

@:include("kore3/framebuffer/framebuffer.h")
@:native("kore_fb_texture_filter")
@:native.prefix("KORE_FB_TEXTURE_FILTER_")
@:cpp.enum extern class $FramebufferTextureFilter {
	var POINT;
	var LINEAR;
	var ANISOTROPIC;
}

@:include("kore3/framebuffer/framebuffer.h")
@:native("kore_fb_mipmap_filter")
@:native.prefix("KORE_FB_MIPMAP_FILTER_")
@:cpp.enum extern class $FramebufferMipmapFilter {
	var NONE;
	var POINT;
	var LINEAR;
}

@:include("kore3/framebuffer/framebuffer.h")
@:cpp.api extern class Framebuffer {
	public static var width(get, never):cpp.UInt32;
	public static var height(get, never):cpp.UInt32;
	public static var stride(get, never):cpp.UInt32;
	public static var pixels(get, never):cpp.RawPointer<cpp.UInt8>;

	public static inline function init():Void
		@cpp kore_fb_init();

	public static inline function begin():Void
		@cpp kore_fb_begin();

	public static inline function end():Void
		@cpp kore_fb_end();

	private static inline function get_width():cpp.UInt32
		return @cpp kore_fb_width();

	private static inline function get_height():cpp.UInt32
		return @cpp kore_fb_height();

	private static inline function get_stride():cpp.UInt32
		return untyped __cpp__("kore_framebuffer_stride");

	private static inline function get_pixels():cpp.RawPointer<cpp.UInt8>
		return untyped __cpp__("kore_framebuffer_pixels");

	public static inline function setPixel(x:cpp.UInt32, y:cpp.UInt32, red:cpp.UInt8, green:cpp.UInt8, blue:cpp.UInt8):Void
		@cpp kore_fb_set_pixel(x, y, red, green, blue);

	public static inline function setTextureMagnificationFilter(filter:FramebufferTextureFilter):Void
		@cpp kore_fb_set_texture_magnification_filter(filter);

	public static inline function setTextureMinificationFilter(filter:FramebufferTextureFilter):Void
		@cpp kore_fb_set_texture_minification_filter(filter);

	public static inline function setTextureMipmapFilter(filter:FramebufferMipmapFilter):Void
		@cpp kore_fb_set_texture_mipmap_filter(filter);
}

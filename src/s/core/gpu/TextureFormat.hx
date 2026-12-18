package s.core.gpu;

@:include("kore3/gpu/textureformat.h")
extern enum abstract TextureFormatType(Int) from Int to Int {
	var FLOAT = 0;
	var UINT = 1;
	var INT = 2;
	var UNORM = 3;
	var SNORM = 4;
}

@:include("kore3/gpu/textureformat.h")
@:cpp.api extern enum abstract TextureFormat(Int) from Int to Int {
	var UNDEFINED = 0;
	var R8_UNORM = 1;
	var R8_SNORM = 2;
	var R8_UINT = 3;
	var R8_SINT = 4;
	var R16_UINT = 5;
	var R16_SINT = 6;
	var R16_FLOAT = 7;
	var RG8_UNORM = 8;
	var RG8_SNORM = 9;
	var RG8_UINT = 10;
	var RG8_SINT = 11;
	var R32_UINT = 12;
	var R32_SINT = 13;
	var R32_FLOAT = 14;
	var RG16_UINT = 15;
	var RG16_SINT = 16;
	var RG16_FLOAT = 17;
	var RGBA8_UNORM = 18;
	var RGBA8_UNORM_SRGB = 19;
	var RGBA8_SNORM = 20;
	var RGBA8_UINT = 21;
	var RGBA8_SINT = 22;
	var BGRA8_UNORM = 23;
	var BGRA8_UNORM_SRGB = 24;
	var RGB9E5U_FLOAT = 25;
	var RGB10A2_UINT = 26;
	var RGB10A2_UNORM = 27;
	var RG11B10U_FLOAT = 28;
	var RG32_UINT = 29;
	var RG32_SINT = 30;
	var RG32_FLOAT = 31;
	var RGBA16_UINT = 32;
	var RGBA16_SINT = 33;
	var RGBA16_FLOAT = 34;
	var RGBA32_UINT = 35;
	var RGBA32_SINT = 36;
	var RGBA32_FLOAT = 37;
	var DEPTH16_UNORM = 38;
	var DEPTH24_NOTHING8 = 39;
	var DEPTH24_STENCIL8 = 40;
	var DEPTH32_FLOAT = 41;
	var DEPTH32_FLOAT_STENCIL8_NOTHING24 = 42;

	public static inline function byteSize(format:TextureFormat):cpp.UInt32
		return @cpp kore_gpu_texture_format_byte_size(format);

	public static inline function getType(format:TextureFormat):TextureFormatType
		return @cpp kore_gpu_texture_format_get_type(format);

	public static inline function isDepth(format:TextureFormat):Bool
		return @cpp kore_gpu_texture_format_is_depth(format);
}

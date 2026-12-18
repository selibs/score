package s.core;

@:include("kore3/image.h")
@:native("kore_image_compression")
@:native.prefix("KORE_IMAGE_COMPRESSION_")
@:cpp.enum extern class $ImageCompression {
	var NONE;
	var DXT5;
	var ASTC;
	var PVRTC;
}

@:include("kore3/image.h")
@:native("kore_image_format")
@:native.prefix("KORE_IMAGE_FORMAT_")
@:cpp.enum extern class $ImageFormat {
	var RGBA32;
	var GREY8;
	var RGB24;
	var RGBA128;
	var RGBA64;
	var A32;
	var BGRA32;
	var A16;
}

@:include("kore3/image.h")
@:native("kore_image")
@:cpp.struct extern class $Image {
	public var width:Int;
	public var height:Int;
	public var depth:Int;
	public var format:ImageFormat;
	@:native("internal_format") public var internalFormat:cpp.UInt32;
	public var compression:ImageCompression;
	public var data:cpp.RawPointer<cpp.Void>;
	@:native("data_size") public var dataSize:cpp.SizeT;
}

@:include("kore3/image.h")
@:native("kore_image_read_callbacks")
@:cpp.struct extern class $ImageReadCallbacks {}

@:include("kore3/image.h")
@:cpp.api extern abstract Image($Image) {
	public inline function new()
		this = untyped __cpp__("kore_image{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Image>
		return cpp.RawPointer.addressOf(this);

	public var width(get, never):Int;
	public var height(get, never):Int;
	public var depth(get, never):Int;
	public var format(get, never):ImageFormat;
	public var compression(get, never):ImageCompression;
	public var data(get, never):cpp.RawPointer<cpp.Void>;
	public var dataSize(get, never):cpp.SizeT;

	private inline function get_width():Int
		return this.width;

	private inline function get_height():Int
		return this.height;

	private inline function get_depth():Int
		return this.depth;

	private inline function get_format():ImageFormat
		return this.format;

	private inline function get_compression():ImageCompression
		return this.compression;

	private inline function get_data():cpp.RawPointer<cpp.Void>
		return this.data;

	private inline function get_dataSize():cpp.SizeT
		return this.dataSize;

	public inline function init(memory:cpp.RawPointer<cpp.Void>, width:Int, height:Int, format:ImageFormat):cpp.SizeT
		return @cpp kore_image_init(@addr this, memory, width, height, format);

	public inline function init3d(memory:cpp.RawPointer<cpp.Void>, width:Int, height:Int, depth:Int, format:ImageFormat):cpp.SizeT
		return @cpp kore_image_init3d(@addr this, memory, width, height, depth, format);

	public static inline function sizeFromFile(filename:String):cpp.SizeT
		return @cpp kore_image_size_from_file(@ccs filename);

	public static inline function sizeFromCallbacks(callbacks:ImageReadCallbacks, userData:cpp.RawPointer<cpp.Void>, format:String):cpp.SizeT
		return @cpp kore_image_size_from_callbacks(callbacks, userData, @ccs format);

	public static inline function sizeFromEncodedBytes(data:cpp.RawPointer<cpp.Void>, dataSize:cpp.SizeT, formatHint:String):cpp.SizeT
		return @cpp kore_image_size_from_encoded_bytes(data, dataSize, @ccs formatHint);

	public inline function initFromFile(memory:cpp.RawPointer<cpp.Void>, filename:String):cpp.SizeT
		return @cpp kore_image_init_from_file(@addr this, memory, @ccs filename);

	public inline function initFromFileWithStride(memory:cpp.RawPointer<cpp.Void>, filename:String, stride:cpp.UInt32):cpp.SizeT
		return @cpp kore_image_init_from_file_with_stride(@addr this, memory, @ccs filename, stride);

	public inline function initFromCallbacks(memory:cpp.RawPointer<cpp.Void>, callbacks:ImageReadCallbacks, userData:cpp.RawPointer<cpp.Void>, format:String):cpp.SizeT
		return @cpp kore_image_init_from_callbacks(@addr this, memory, callbacks, userData, @ccs format);

	public inline function initFromCallbacksWithStride(memory:cpp.RawPointer<cpp.Void>, callbacks:ImageReadCallbacks, userData:cpp.RawPointer<cpp.Void>,
			format:String, stride:cpp.UInt32):cpp.SizeT
		return @cpp kore_image_init_from_callbacks_with_stride(@addr this, memory, callbacks, userData, @ccs format, stride);

	public inline function initFromEncodedBytes(memory:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>, dataSize:cpp.SizeT, format:String):cpp.SizeT
		return @cpp kore_image_init_from_encoded_bytes(@addr this, memory, data, dataSize, @ccs format);

	public inline function initFromEncodedBytesWithStride(memory:cpp.RawPointer<cpp.Void>, data:cpp.RawPointer<cpp.Void>, dataSize:cpp.SizeT, format:String,
			stride:cpp.UInt32):cpp.SizeT
		return @cpp kore_image_init_from_encoded_bytes_with_stride(@addr this, memory, data, dataSize, @ccs format, stride);

	public inline function initFromBytes(data:cpp.RawPointer<cpp.Void>, width:Int, height:Int, format:ImageFormat):Void
		@cpp kore_image_init_from_bytes(@addr this, data, width, height, format);

	public inline function initFromBytes3d(data:cpp.RawPointer<cpp.Void>, width:Int, height:Int, depth:Int, format:ImageFormat):Void
		@cpp kore_image_init_from_bytes3d(@addr this, data, width, height, depth, format);

	public inline function destroy():Void
		@cpp kore_image_destroy(@addr this);

	public inline function at(x:Int, y:Int):cpp.UInt32
		return @cpp kore_image_at(@addr this, x, y);

	public inline function atRaw(x:Int, y:Int):cpp.RawPointer<cpp.Void>
		return @cpp kore_image_at_raw(@addr this, x, y);

	public inline function getPixels():cpp.RawPointer<cpp.UInt8>
		return @cpp kore_image_get_pixels(@addr this);

	public static inline function formatSizeOf(format:ImageFormat):Int
		return @cpp kore_image_format_sizeof(format);
}

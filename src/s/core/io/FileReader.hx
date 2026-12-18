package s.core.io;

@:include("kore3/io/filereader.h")
extern enum abstract FileType(Int) from Int to Int {
	var ASSET = 0;
	var SAVE = 1;
}

@:include("kore3/io/filereader.h")
@:native("kore_file_reader")
@:cpp.struct extern class $FileReader {
	public var data:cpp.RawPointer<cpp.Void>;
	public var size:cpp.SizeT;
	public var offset:cpp.SizeT;
}

@:include("kore3/io/filereader.h")
@:cpp.api extern abstract FileReader($FileReader) {
	public inline function new()
		this = untyped __cpp__("kore_file_reader{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$FileReader>
		return cpp.RawPointer.addressOf(this);

	public static inline function setCallback(callback:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_file_reader_set_callback((bool (*)(kore_file_reader *, const char *, kore_file_type)){0})", callback);

	public inline function open(filepath:String, type:FileType):Bool
		return @cpp kore_file_reader_open(@addr this, @ccs filepath, type);

	public inline function fromMemory(data:cpp.RawPointer<cpp.Void>, size:cpp.SizeT):Bool
		return @cpp kore_file_reader_from_memory(@addr this, data, size);

	public inline function close():Bool
		return @cpp kore_file_reader_close(@addr this);

	public inline function read(data:cpp.RawPointer<cpp.Void>, size:cpp.SizeT):cpp.SizeT
		return @cpp kore_file_reader_read(@addr this, data, size);

	public var fileSize(get, never):cpp.SizeT;
	public var position(get, never):cpp.SizeT;

	private inline function get_fileSize():cpp.SizeT
		return @cpp kore_file_reader_size(@addr this);

	private inline function get_position():cpp.SizeT
		return @cpp kore_file_reader_pos(@addr this);

	public inline function seek(pos:cpp.SizeT):Bool
		return @cpp kore_file_reader_seek(@addr this, pos);

	public static inline function readF32LE(data:cpp.RawPointer<cpp.UInt8>):Float
		return @cpp kore_read_f32le(data);

	public static inline function readF32BE(data:cpp.RawPointer<cpp.UInt8>):Float
		return @cpp kore_read_f32be(data);

	public static inline function readU64LE(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt64
		return @cpp kore_read_u64le(data);

	public static inline function readU64BE(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt64
		return @cpp kore_read_u64be(data);

	public static inline function readS64LE(data:cpp.RawPointer<cpp.UInt8>):cpp.Int64
		return @cpp kore_read_s64le(data);

	public static inline function readS64BE(data:cpp.RawPointer<cpp.UInt8>):cpp.Int64
		return @cpp kore_read_s64be(data);

	public static inline function readU32LE(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt32
		return @cpp kore_read_u32le(data);

	public static inline function readU32BE(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt32
		return @cpp kore_read_u32be(data);

	public static inline function readS32LE(data:cpp.RawPointer<cpp.UInt8>):cpp.Int32
		return @cpp kore_read_s32le(data);

	public static inline function readS32BE(data:cpp.RawPointer<cpp.UInt8>):cpp.Int32
		return @cpp kore_read_s32be(data);

	public static inline function readU16LE(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt16
		return @cpp kore_read_u16le(data);

	public static inline function readU16BE(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt16
		return @cpp kore_read_u16be(data);

	public static inline function readS16LE(data:cpp.RawPointer<cpp.UInt8>):cpp.Int16
		return @cpp kore_read_s16le(data);

	public static inline function readS16BE(data:cpp.RawPointer<cpp.UInt8>):cpp.Int16
		return @cpp kore_read_s16be(data);

	public static inline function readU8(data:cpp.RawPointer<cpp.UInt8>):cpp.UInt8
		return @cpp kore_read_u8(data);

	public static inline function readS8(data:cpp.RawPointer<cpp.UInt8>):cpp.Int8
		return @cpp kore_read_s8(data);
}

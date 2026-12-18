package s.core.io;

@:include("kore3/io/filewriter.h")
@:native("kore_file_writer")
@:cpp.struct extern class $FileWriter {
	public var file:cpp.RawPointer<cpp.Void>;
	public var mounted:Bool;
}

@:include("kore3/io/filewriter.h")
@:cpp.api extern abstract FileWriter($FileWriter) {
	public inline function new()
		this = untyped __cpp__("kore_file_writer{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$FileWriter>
		return cpp.RawPointer.addressOf(this);

	public inline function open(filepath:String):Bool
		return @cpp kore_file_writer_open(@addr this, @ccs filepath);

	public inline function write(data:cpp.RawPointer<cpp.Void>, size:Int):Void
		@cpp kore_file_writer_write(@addr this, data, size);

	public inline function close():Void
		@cpp kore_file_writer_close(@addr this);
}

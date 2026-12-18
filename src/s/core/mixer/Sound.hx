package s.core.mixer;

@:include("kore3/mixer/sound.h")
extern enum abstract AudioFormat(Int) from Int to Int {
	var WAV = 0;
	var OGG = 1;
}

@:include("kore3/mixer/sound.h")
@:native("kore_mixer_sound")
@:cpp.struct extern class $Sound {
	@:native("channel_count") public var channelCount:cpp.UInt8;
	@:native("bits_per_sample") public var bitsPerSample:cpp.UInt8;
	@:native("samples_per_second") public var samplesPerSecond:cpp.UInt32;
	public var size:Int;
	@:native("sample_rate_pos") public var sampleRatePos:Float;
	public var volume:Float;
	@:native("in_use") public var inUse:Bool;
}

@:include("kore3/mixer/sound.h")
extern abstract Sound(cpp.RawPointer<$Sound>) {
	private inline function new(pointer:cpp.RawPointer<$Sound>)
		this = pointer;

	@:from public static inline function fromRawPointer(pointer:cpp.RawPointer<$Sound>):Sound
		return new Sound(pointer);

	@:to public inline function toRawPointer():cpp.RawPointer<$Sound>
		return this;

	public static inline function create(filename:String):Sound
		return new Sound(untyped __cpp__("kore_mixer_sound_create({0}.utf8_str())", filename));

	public static inline function createFromBuffer(audioData:cpp.RawPointer<cpp.UInt8>, size:cpp.UInt32, format:AudioFormat):Sound
		return new Sound(untyped __cpp__("kore_mixer_sound_create_from_buffer({0}, {1}, {2})", audioData, size, format));

	public inline function destroy():Void
		untyped __cpp__("kore_mixer_sound_destroy({0})", this);

	public var volume(get, set):Float;

	private inline function get_volume():Float
		return untyped __cpp__("kore_mixer_sound_volume({0})", this);

	private inline function set_volume(value:Float):Float {
		untyped __cpp__("kore_mixer_sound_set_volume({0}, {1})", this, value);
		return value;
	}
}

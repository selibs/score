package s.core.mixer;

@:include("kore3/mixer/soundstream.h")
@:native("kore_mixer_sound_stream")
@:cpp.struct extern class $SoundStream {}

@:include("kore3/mixer/soundstream.h")
extern abstract SoundStream(cpp.RawPointer<$SoundStream>) {
	private inline function new(pointer:cpp.RawPointer<$SoundStream>)
		this = pointer;

	@:from public static inline function fromRawPointer(pointer:cpp.RawPointer<$SoundStream>):SoundStream
		return new SoundStream(pointer);

	@:to public inline function toRawPointer():cpp.RawPointer<$SoundStream>
		return this;

	public static inline function create(filename:String, looping:Bool):SoundStream
		return new SoundStream(untyped __cpp__("kore_mixer_sound_stream_create({0}.utf8_str(), {1})", filename, looping));

	public inline function nextFrame():cpp.RawPointer<Float>
		return untyped __cpp__("kore_mixer_sound_stream_next_frame({0})", this);

	public var channels(get, never):Int;
	public var sampleRate(get, never):Int;
	public var looping(get, set):Bool;
	public var ended(get, never):Bool;
	public var length(get, never):Float;
	public var position(get, never):Float;
	public var volume(get, set):Float;

	private inline function get_channels():Int
		return untyped __cpp__("kore_mixer_sound_stream_channels({0})", this);

	private inline function get_sampleRate():Int
		return untyped __cpp__("kore_mixer_sound_stream_sample_rate({0})", this);

	private inline function get_looping():Bool
		return untyped __cpp__("kore_mixer_sound_stream_looping({0})", this);

	private inline function set_looping(loop:Bool):Bool {
		untyped __cpp__("kore_mixer_sound_stream_set_looping({0}, {1})", this, loop);
		return loop;
	}

	private inline function get_ended():Bool
		return untyped __cpp__("kore_mixer_sound_stream_ended({0})", this);

	private inline function get_length():Float
		return untyped __cpp__("kore_mixer_sound_stream_length({0})", this);

	private inline function get_position():Float
		return untyped __cpp__("kore_mixer_sound_stream_position({0})", this);

	public inline function reset():Void
		untyped __cpp__("kore_mixer_sound_stream_reset({0})", this);

	private inline function get_volume():Float
		return untyped __cpp__("kore_mixer_sound_stream_volume({0})", this);

	private inline function set_volume(value:Float):Float {
		untyped __cpp__("kore_mixer_sound_stream_set_volume({0}, {1})", this, value);
		return value;
	}
}

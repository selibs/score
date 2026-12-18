package s.core.mixer;

import s.core.audio.Audio.AudioBuffer;

@:include("kore3/mixer/mixer.h")
@:native("kore_mixer_channel")
@:cpp.struct extern class $MixerChannel {}

@:include("kore3/mixer/mixer.h")
extern abstract MixerChannel(cpp.RawPointer<$MixerChannel>) {
	private inline function new(pointer:cpp.RawPointer<$MixerChannel>)
		this = pointer;

	@:from public static inline function fromRawPointer(pointer:cpp.RawPointer<$MixerChannel>):MixerChannel
		return new MixerChannel(pointer);

	@:to public inline function toRawPointer():cpp.RawPointer<$MixerChannel>
		return this;

	public var volume(get, set):Float;

	private inline function get_volume():Float
		return untyped __cpp__("kore_mixer_channel_get_volume({0})", this);

	private inline function set_volume(value:Float):Float {
		untyped __cpp__("kore_mixer_channel_set_volume({0}, {1})", this, value);
		return value;
	}
}

@:include("kore3/mixer/mixer.h")
extern class Mixer {
	public static inline function init():Void
		untyped __cpp__("kore_mixer_init()");

	public static inline function playSound(sound:Sound, loop:Bool, pitch:Float, unique:Bool):MixerChannel
		return MixerChannel.fromRawPointer(untyped __cpp__("kore_mixer_play_sound({0}, {1}, {2}, {3})", sound.toRawPointer(), loop, pitch, unique));

	public static inline function stopSound(sound:Sound):Void
		untyped __cpp__("kore_mixer_stop_sound({0})", sound.toRawPointer());

	public static inline function playSoundStream(stream:SoundStream):Void
		untyped __cpp__("kore_mixer_play_sound_stream({0})", stream.toRawPointer());

	public static inline function stopSoundStream(stream:SoundStream):Void
		untyped __cpp__("kore_mixer_stop_sound_stream({0})", stream.toRawPointer());

	public static inline function mix(buffer:AudioBuffer, samples:cpp.UInt32):Void
		untyped __cpp__("kore_mixer_mix({0}, {1})", buffer.toRawPointer(), samples);
}

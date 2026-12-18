package s.core.audio;

@:include("kore3/audio/audio.h")
@:native("kore_audio_buffer")
@:cpp.struct extern class $AudioBuffer {
	@:native("channel_count") public var channelCount:cpp.UInt8;
	@:native("data_size") public var dataSize:cpp.UInt32;
	@:native("read_location") public var readLocation:cpp.UInt32;
	@:native("write_location") public var writeLocation:cpp.UInt32;
}

@:include("kore3/audio/audio.h")
extern abstract AudioBuffer($AudioBuffer) {
	public inline function new()
		this = untyped __cpp__("kore_audio_buffer{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$AudioBuffer>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/audio/audio.h")
@:cpp.api extern class Audio {
	public static inline final MAX_CHANNELS = 8;

	public static var samplesPerSecond(get, never):cpp.UInt32;

	public static inline function init():Void
		@cpp kore_audio_init();

	public static inline function setCallback(callback:cpp.RawPointer<cpp.Void>, userdata:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_audio_set_callback((void (*)(kore_audio_buffer *, uint32_t, void *)){0}, {1})", callback, userdata);

	private static inline function get_samplesPerSecond():cpp.UInt32
		return @cpp kore_audio_samples_per_second();

	public static inline function setSampleRateCallback(callback:cpp.RawPointer<cpp.Void>, userdata:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_audio_set_sample_rate_callback((void (*)(void *)){0}, {1})", callback, userdata);

	public static inline function update():Void
		@cpp kore_audio_update();

	public static inline function shutdown():Void
		@cpp kore_audio_shutdown();
}

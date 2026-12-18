package s.core;

import s.core.gpu.Texture.Texture;

@:include("kore3/video.h")
@:native("kore_video")
@:cpp.struct extern class $Video {}

@:include("kore3/video.h")
@:cpp.api extern abstract Video($Video) {
	public inline function new()
		this = untyped __cpp__("kore_video{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Video>
		return cpp.RawPointer.addressOf(this);

	public static inline function formats():cpp.RawPointer<cpp.ConstCharStar>
		return @cpp kore_video_formats();

	public inline function init(filename:String):Void
		@cpp kore_video_init(@addr this, @ccs filename);

	public inline function destroy():Void
		@cpp kore_video_destroy(@addr this);

	public inline function play(loop:Bool):Void
		@cpp kore_video_play(@addr this, loop);

	public inline function pause():Void
		@cpp kore_video_pause(@addr this);

	public inline function stop():Void
		@cpp kore_video_stop(@addr this);

	public var width(get, never):Int;
	public var height(get, never):Int;
	public var currentImage(get, never):cpp.RawPointer<Texture>;
	public var duration(get, never):Float;
	public var position(get, never):Float;
	public var finished(get, never):Bool;
	public var paused(get, never):Bool;

	private inline function get_width():Int
		return @cpp kore_video_width(@addr this);

	private inline function get_height():Int
		return @cpp kore_video_height(@addr this);

	private inline function get_currentImage():cpp.RawPointer<Texture>
		return @cpp kore_video_current_image(@addr this);

	private inline function get_duration():Float
		return @cpp kore_video_duration(@addr this);

	private inline function get_position():Float
		return @cpp kore_video_position(@addr this);

	private inline function get_finished():Bool
		return @cpp kore_video_finished(@addr this);

	private inline function get_paused():Bool
		return @cpp kore_video_paused(@addr this);

	public inline function update(time:Float):Void
		@cpp kore_video_update(@addr this, time);
}

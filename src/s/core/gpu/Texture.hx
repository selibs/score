package s.core.gpu;

@:include("kore3/gpu/texture.h")
extern enum abstract TextureViewDimension(Int) from Int to Int {
	var DIMENSION_1D = 0;
	var DIMENSION_2D = 1;
	var DIMENSION_2DARRAY = 2;
	var DIMENSION_CUBE = 3;
	var DIMENSION_CUBEARRAY = 4;
	var DIMENSION_3D = 5;
}

@:include("kore3/gpu/texture.h")
extern enum abstract TextureAspect(Int) from Int to Int {
	var ALL = 0;
	var DEPTH_ONLY = 1;
	var STENCIL_ONLY = 2;
}

@:include("kore3/gpu/texture.h")
@:native("kore_gpu_texture")
@:cpp.struct extern class $Texture {
	public var width:cpp.UInt32;
	public var height:cpp.UInt32;
	public var format:TextureFormat;
}

@:include("kore3/gpu/texture.h")
@:cpp.api extern abstract Texture($Texture) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_texture{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Texture>
		return cpp.RawPointer.addressOf(this);

	public var width(get, set):cpp.UInt32;
	public var height(get, set):cpp.UInt32;
	public var format(get, set):TextureFormat;

	private inline function get_width():cpp.UInt32
		return this.width;

	private inline function set_width(value:cpp.UInt32):cpp.UInt32 {
		this.width = value;
		return value;
	}

	private inline function get_height():cpp.UInt32
		return this.height;

	private inline function set_height(value:cpp.UInt32):cpp.UInt32 {
		this.height = value;
		return value;
	}

	private inline function get_format():TextureFormat
		return this.format;

	private inline function set_format(value:TextureFormat):TextureFormat {
		this.format = value;
		return value;
	}

	public inline function setName(name:String):Void
		@cpp kore_gpu_texture_set_name(@addr this, @ccs name);

	public inline function destroy():Void
		@cpp kore_gpu_texture_destroy(@addr this);
}

@:include("kore3/gpu/texture.h")
@:native("kore_gpu_texture_view")
@:cpp.struct extern class $TextureView {
	public var texture:cpp.RawPointer<$Texture>;
	public var format:TextureFormat;
	public var dimension:TextureViewDimension;
	public var aspect:TextureAspect;
	@:native("base_mip_level") public var baseMipLevel:cpp.UInt32;
	@:native("mip_level_count") public var mipLevelCount:cpp.UInt32;
	@:native("base_array_layer") public var baseArrayLayer:cpp.UInt32;
	@:native("array_layer_count") public var arrayLayerCount:cpp.UInt32;
}

@:include("kore3/gpu/texture.h")
extern abstract TextureView($TextureView) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_texture_view{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$TextureView>
		return cpp.RawPointer.addressOf(this);
}

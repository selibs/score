package s.core.gpu;

import s.core.gpu.Raytracing.RaytracingHierarchy;
import s.core.gpu.Raytracing.RaytracingVolume;

@:include("kore3/gpu/device.h")
@:native("kore_gpu_device_wishlist")
@:cpp.struct extern class $DeviceWishlist {
	public var nothing:Int;
}

@:include("kore3/gpu/device.h")
extern abstract DeviceWishlist($DeviceWishlist) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_device_wishlist{}");

	@:from public static inline function fromStruct(value:{?nothing:Int}):DeviceWishlist {
		var wishlist = new DeviceWishlist();
		if (value.nothing != null)
			wishlist.nothing = value.nothing;
		return wishlist;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$DeviceWishlist>
		return cpp.RawPointer.addressOf(this);

	public var nothing(get, set):Int;

	private inline function get_nothing():Int
		return this.nothing;

	private inline function set_nothing(value:Int):Int {
		this.nothing = value;
		return value;
	}
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_buffer_usage")
@:native.prefix("KORE_GPU_BUFFER_USAGE_")
@:cpp.enum extern class $BufferUsage {
	@:native("CPU_READ") var CPURead = 0x0001;
	@:native("CPU_WRITE") var CPUWrite = 0x0002;
	@:native("COPY_SRC") var CopySrc = 0x0004;
	@:native("COPY_DST") var CopyDst = 0x0008;
	var INDEX = 0x0010;
	var INDIRECT = 0x0020;
	@:native("QUERY_RESOLVE") var QueryResolve = 0x0040;
	@:native("RAYTRACING_VOLUME") var RaytracingVolume = 0x0080;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_buffer_parameters")
@:cpp.struct extern class $BufferParameters {
	public var size:cpp.UInt64;
	@:native("usage_flags") public var usageFlags:cpp.UInt32;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_texture_dimension")
@:native.prefix("KORE_GPU_TEXTURE_DIMENSION_")
@:cpp.enum extern class $TextureDimension {
	var DIMENSION_1D;
	var DIMENSION_2D;
	var DIMENSION_3D;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_texture_usage")
@:native.prefix("KORE_GPU_TEXTURE_USAGE_")
@:cpp.enum extern class $TextureUsage {
	@:native("COPY_SRC") var CopySrc = 0x0001;
	@:native("COPY_DST") var CopyDst = 0x0002;
	@:native("RENDER_ATTACHMENT") var RenderAttachment = 0x0004;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_texture_parameters")
@:cpp.struct extern class $TextureParameters {
	public var width:cpp.UInt32;
	public var height:cpp.UInt32;
	@:native("depth_or_array_layers") public var depthOrArrayLayers:cpp.UInt32;
	@:native("mip_level_count") public var mipLevelCount:cpp.UInt32;
	@:native("sample_count") public var sampleCount:cpp.UInt32;
	public var dimension:TextureDimension;
	public var format:TextureFormat;
	public var usage:cpp.UInt32;
	@:native("view_formats") public var viewFormats:cpp.RawPointer<TextureFormat>;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_address_mode")
@:native.prefix("KORE_GPU_ADDRESS_MODE_")
@:cpp.enum extern class $AddressMode {
	@:native("CLAMP_TO_EDGE") var ClampToEdge;
	var REPEAT;
	@:native("MIRROR_REPEAT") var MirrorRepeat;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_filter_mode")
@:native.prefix("KORE_GPU_FILTER_MODE_")
@:cpp.enum extern class $FilterMode {
	var NEAREST;
	var LINEAR;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_mipmap_filter_mode")
@:native.prefix("KORE_GPU_MIPMAP_FILTER_MODE_")
@:cpp.enum extern class $MipmapFilterMode {
	var NEAREST;
	var LINEAR;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_compare_function")
@:native.prefix("KORE_GPU_COMPARE_FUNCTION_")
@:cpp.enum extern class $CompareFunction {
	var UNDEFINED;
	var NEVER;
	var LESS;
	var EQUAL;
	@:native("LESS_EQUAL") var LessEqual;
	var GREATER;
	@:native("NOT_EQUAL") var NotEqual;
	@:native("GREATER_EQUAL") var GreaterEqual;
	var ALWAYS;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_sampler_parameters")
@:cpp.struct extern class $SamplerParameters {
	@:native("address_mode_u") public var addressModeU:AddressMode;
	@:native("address_mode_v") public var addressModeV:AddressMode;
	@:native("address_mode_w") public var addressModeW:AddressMode;
	@:native("min_filter") public var minFilter:FilterMode;
	@:native("mag_filter") public var magFilter:FilterMode;
	@:native("mipmap_filter") public var mipmapFilter:MipmapFilterMode;
	@:native("lod_min_clamp") public var lodMinClamp:Float;
	@:native("lod_max_clamp") public var lodMaxClamp:Float;
	public var compare:CompareFunction;
	@:native("max_anisotropy") public var maxAnisotropy:cpp.UInt16;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_command_list_type")
@:native.prefix("KORE_GPU_COMMAND_LIST_TYPE_")
@:cpp.enum extern class $CommandListType {
	var GRAPHICS;
	var COMPUTE;
	var COPY;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_query_set")
@:cpp.struct extern class $QuerySet {}

@:include("kore3/gpu/device.h")
extern abstract QuerySet($QuerySet) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_query_set{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$QuerySet>
		return cpp.RawPointer.addressOf(this);
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_query_type")
@:native.prefix("KORE_GPU_QUERY_TYPE_")
@:cpp.enum extern class $QueryType {
	var OCCLUSION;
	var TIMESTAMP;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_query_set_parameters")
@:cpp.struct extern class $QuerySetParameters {
	public var type:QueryType;
	public var count:cpp.UInt32;
}

@:include("kore3/gpu/device.h")
@:native("kore_gpu_device")
@:cpp.struct extern class $Device {
	public static inline function create(wishlist:DeviceWishlist):$Device {
		var device:$Device = untyped __cpp__("kore_gpu_device{}");
		@cpp kore_gpu_device_create(@addr device, @addr wishlist);
		return device;
	}

	public inline function destroy():Void
		@cpp kore_gpu_device_destroy(@addr this);

	public inline function setName(name:String):Void
		@cpp kore_gpu_device_set_name(@addr this, @ccs name);

	public inline function createBuffer(parameters:BufferParameters, buffer:Buffer):Void
		@cpp kore_gpu_device_create_buffer(@addr this, @addr parameters, @addr buffer);

	public inline function createTexture(parameters:TextureParameters, texture:Texture):Void
		@cpp kore_gpu_device_create_texture(@addr this, @addr parameters, @addr texture);

	public inline function getFramebuffer():cpp.RawPointer<Texture>
		return @cpp kore_gpu_device_get_framebuffer(@addr this);

	public inline function framebufferFormat():TextureFormat
		return @cpp kore_gpu_device_framebuffer_format(@addr this);

	public inline function createSampler(parameters:SamplerParameters, sampler:Sampler):Void
		@cpp kore_gpu_device_create_sampler(@addr this, @addr parameters, @addr sampler);

	public inline function createCommandList(type:CommandListType, list:CommandList):Void
		@cpp kore_gpu_device_create_command_list(@addr this, type, @addr list);

	public inline function createQuerySet(parameters:QuerySetParameters, querySet:QuerySet):Void
		@cpp kore_gpu_device_create_query_set(@addr this, @addr parameters, @addr querySet);

	public inline function createFence(fence:Fence):Void
		@cpp kore_gpu_device_create_fence(@addr this, @addr fence);

	public inline function executeCommandList(list:CommandList):Void
		@cpp kore_gpu_device_execute_command_list(@addr this, @addr list);

	public inline function waitUntilIdle():Void
		@cpp kore_gpu_device_wait_until_idle(@addr this);

	public inline function createRaytracingVolume(vertexBuffer:Buffer, vertexCount:cpp.UInt64, indexBuffer:Buffer, indexCount:cpp.UInt32, volume:RaytracingVolume):Void
		@cpp kore_gpu_device_create_raytracing_volume(@addr this, @addr vertexBuffer, vertexCount, @addr indexBuffer, indexCount, @addr volume);

	public inline function createRaytracingHierarchy(volumes:cpp.RawPointer<cpp.RawPointer<RaytracingVolume>>, volumeTransforms:cpp.RawPointer<cpp.Void>, volumesCount:cpp.UInt32, hierarchy:RaytracingHierarchy):Void
		@cpp kore_gpu_device_create_raytracing_hierarchy(@addr this, volumes, volumeTransforms, volumesCount, @addr hierarchy);

	public inline function alignTextureRowBytes(rowBytes:cpp.UInt32):cpp.UInt32
		return @cpp kore_gpu_device_align_texture_row_bytes(@addr this, rowBytes);

	public inline function signal(listType:CommandListType, fence:Fence, value:cpp.UInt64):Void
		@cpp kore_gpu_device_signal(@addr this, listType, @addr fence, value);

	public inline function wait(listType:CommandListType, fence:Fence, value:cpp.UInt64):Void
		@cpp kore_gpu_device_wait(@addr this, listType, @addr fence, value);
}

@:include("kore3/gpu/device.h")
@:forward
extern abstract Device($Device) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_device{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Device>
		return cpp.RawPointer.addressOf(this);

	public static inline function create(wishlist:DeviceWishlist):Device {
		var device = new Device();
		untyped __cpp__("kore_gpu_device_create({0}, {1})", device.toRawPointer(), wishlist.toRawPointer());
		return device;
	}

	public inline function destroy():Void
		untyped __cpp__("kore_gpu_device_destroy({0})", toRawPointer());

	public inline function setName(name:String):Void
		untyped __cpp__("kore_gpu_device_set_name({0}, {1}.utf8_str())", toRawPointer(), name);
}

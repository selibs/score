package s.core.gpu;

import s.core.gpu.Device.QuerySet;
import s.core.gpu.Raytracing.RaytracingHierarchy;
import s.core.gpu.Raytracing.RaytracingVolume;
import s.core.gpu.Texture.TextureAspect;
import s.core.gpu.Texture.TextureView;

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_load_op")
@:native.prefix("KORE_GPU_LOAD_OP_")
@:cpp.enum extern class $LoadOp {
	var LOAD;
	var CLEAR;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_store_op")
@:native.prefix("KORE_GPU_STORE_OP_")
@:cpp.enum extern class $StoreOp {
	var STORE;
	var DISCARD;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_color")
@:cpp.struct extern class $Color {
	public var r:Float;
	public var g:Float;
	public var b:Float;
	public var a:Float;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_render_pass_color_attachment")
@:cpp.struct extern class $RenderPassColorAttachment {
	public var texture:TextureView;
	@:native("depth_slice") public var depthSlice:cpp.UInt32;
	@:native("resolve_target") public var resolveTarget:TextureView;
	@:native("clear_value") public var clearValue:Color;
	@:native("load_op") public var loadOp:LoadOp;
	@:native("store_op") public var storeOp:StoreOp;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_render_pass_depth_stencil_attachment")
@:cpp.struct extern class $RenderPassDepthStencilAttachment {
	public var texture:cpp.RawPointer<Texture>;
	@:native("depth_clear_value") public var depthClearValue:Float;
	@:native("depth_load_op") public var depthLoadOp:LoadOp;
	@:native("depth_store_op") public var depthStoreOp:StoreOp;
	@:native("depth_read_only") public var depthReadOnly:Bool;
	@:native("stencil_clear_value") public var stencilClearValue:cpp.UInt32;
	@:native("stencil_load_op") public var stencilLoadOp:LoadOp;
	@:native("stencil_store_op") public var stencilStoreOp:StoreOp;
	@:native("stencil_read_only") public var stencilReadOnly:Bool;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_render_pass_timestamp_writes")
@:cpp.struct extern class $RenderPassTimestampWrites {
	@:native("query_set") public var querySet:cpp.RawPointer<QuerySet>;
	@:native("beginning_of_pass_write_index") public var beginningOfPassWriteIndex:cpp.UInt32;
	@:native("end_of_pass_write_index") public var endOfPassWriteIndex:cpp.UInt32;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_render_pass_parameters")
@:cpp.struct extern class $RenderPassParameters {
	@:native("color_attachments") public var colorAttachments:cpp.RawPointer<RenderPassColorAttachment>;
	@:native("color_attachments_count") public var colorAttachmentsCount:cpp.SizeT;
	@:native("depth_stencil_attachment") public var depthStencilAttachment:RenderPassDepthStencilAttachment;
	@:native("occlusion_query_set") public var occlusionQuerySet:cpp.RawPointer<QuerySet>;
	@:native("timestamp_writes") public var timestampWrites:RenderPassTimestampWrites;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_image_copy_texture")
@:cpp.struct extern class $ImageCopyTexture {
	public var aspect:TextureAspect;
	@:native("mip_level") public var mipLevel:cpp.UInt32;
	@:native("origin_x") public var originX:cpp.UInt32;
	@:native("origin_y") public var originY:cpp.UInt32;
	@:native("origin_z") public var originZ:cpp.UInt32;
	public var texture:cpp.RawPointer<Texture>;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_image_copy_buffer")
@:cpp.struct extern class $ImageCopyBuffer {
	public var buffer:cpp.RawPointer<Buffer>;
	public var offset:cpp.UInt64;
	@:native("bytes_per_row") public var bytesPerRow:cpp.UInt32;
	@:native("rows_per_image") public var rowsPerImage:cpp.UInt32;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_index_format")
@:native.prefix("KORE_GPU_INDEX_FORMAT_")
@:cpp.enum extern class $IndexFormat {
	var UINT16;
	var UINT32;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_draw_arguments")
@:cpp.struct extern class $DrawArguments {
	@:native("vertex_count") public var vertexCount:cpp.UInt32;
	@:native("instance_count") public var instanceCount:cpp.UInt32;
	@:native("first_vertex") public var firstVertex:cpp.UInt32;
	@:native("first_instance") public var firstInstance:cpp.UInt32;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_draw_indexed_arguments")
@:cpp.struct extern class $DrawIndexedArguments {
	@:native("index_count") public var indexCount:cpp.UInt32;
	@:native("instance_count") public var instanceCount:cpp.UInt32;
	@:native("first_index") public var firstIndex:cpp.UInt32;
	@:native("base_vertex") public var baseVertex:cpp.Int32;
	@:native("first_instance") public var firstInstance:cpp.UInt32;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_compute_arguments")
@:cpp.struct extern class $ComputeArguments {
	@:native("workgroup_count_x") public var workgroupCountX:cpp.UInt32;
	@:native("workgroup_count_y") public var workgroupCountY:cpp.UInt32;
	@:native("workgroup_count_z") public var workgroupCountZ:cpp.UInt32;
}

@:include("kore3/gpu/commandlist.h")
@:native("kore_gpu_command_list")
@:cpp.struct extern class $CommandList {}

@:include("kore3/gpu/commandlist.h")
@:cpp.api extern abstract CommandList($CommandList) {
	public inline function new()
		this = untyped __cpp__("kore_gpu_command_list{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$CommandList>
		return cpp.RawPointer.addressOf(this);

	public inline function destroy():Void
		@cpp kore_gpu_command_list_destroy(@addr this);

	public inline function setName(name:String):Void
		@cpp kore_gpu_command_list_set_name(@addr this, @ccs name);

	public inline function pushDebugGroup(name:String):Void
		@cpp kore_gpu_command_list_push_debug_group(@addr this, @ccs name);

	public inline function popDebugGroup():Void
		@cpp kore_gpu_command_list_pop_debug_group(@addr this);

	public inline function insertDebugMarker(name:String):Void
		@cpp kore_gpu_command_list_insert_debug_marker(@addr this, @ccs name);

	public inline function beginRenderPass(parameters:RenderPassParameters):Void
		@cpp kore_gpu_command_list_begin_render_pass(@addr this, @addr parameters);

	public inline function copyBufferToBuffer(source:Buffer, sourceOffset:cpp.UInt64, destination:Buffer, destinationOffset:cpp.UInt64, size:cpp.UInt64):Void
		@cpp kore_gpu_command_list_copy_buffer_to_buffer(@addr this, @addr source, sourceOffset, @addr destination, destinationOffset, size);

	public inline function copyBufferToTexture(source:ImageCopyBuffer, destination:ImageCopyTexture, width:cpp.UInt32, height:cpp.UInt32, depthOrArrayLayers:cpp.UInt32):Void
		@cpp kore_gpu_command_list_copy_buffer_to_texture(@addr this, @addr source, @addr destination, width, height, depthOrArrayLayers);

	public inline function copyTextureToBuffer(source:ImageCopyTexture, destination:ImageCopyBuffer, width:cpp.UInt32, height:cpp.UInt32, depthOrArrayLayers:cpp.UInt32):Void
		@cpp kore_gpu_command_list_copy_texture_to_buffer(@addr this, @addr source, @addr destination, width, height, depthOrArrayLayers);

	public inline function copyTextureToTexture(source:ImageCopyTexture, destination:ImageCopyTexture, width:cpp.UInt32, height:cpp.UInt32, depthOrArrayLayers:cpp.UInt32):Void
		@cpp kore_gpu_command_list_copy_texture_to_texture(@addr this, @addr source, @addr destination, width, height, depthOrArrayLayers);

	public inline function clearBuffer(buffer:Buffer, offset:cpp.SizeT, size:cpp.UInt64):Void
		@cpp kore_gpu_command_list_clear_buffer(@addr this, @addr buffer, offset, size);

	public inline function resolveQuerySet(querySet:QuerySet, firstQuery:cpp.UInt32, queryCount:cpp.UInt32, destination:Buffer, destinationOffset:cpp.UInt64):Void
		@cpp kore_gpu_command_list_resolve_query_set(@addr this, @addr querySet, firstQuery, queryCount, @addr destination, destinationOffset);

	public inline function setIndexBuffer(buffer:Buffer, indexFormat:IndexFormat, offsetInBytes:cpp.UInt64):Void
		@cpp kore_gpu_command_list_set_index_buffer(@addr this, @addr buffer, indexFormat, offsetInBytes);

	public inline function draw(vertexCount:cpp.UInt32, instanceCount:cpp.UInt32, firstVertex:cpp.UInt32, firstInstance:cpp.UInt32):Void
		@cpp kore_gpu_command_list_draw(@addr this, vertexCount, instanceCount, firstVertex, firstInstance);

	public inline function drawIndexed(indexCount:cpp.UInt32, instanceCount:cpp.UInt32, firstIndex:cpp.UInt32, baseVertex:cpp.Int32, firstInstance:cpp.UInt32):Void
		@cpp kore_gpu_command_list_draw_indexed(@addr this, indexCount, instanceCount, firstIndex, baseVertex, firstInstance);

	public inline function drawIndirect(indirectBuffer:Buffer, indirectOffset:cpp.UInt64, maxDrawCount:cpp.UInt32, countBuffer:Buffer, countOffset:cpp.UInt64):Void
		@cpp kore_gpu_command_list_draw_indirect(@addr this, @addr indirectBuffer, indirectOffset, maxDrawCount, @addr countBuffer, countOffset);

	public inline function drawIndexedIndirect(indirectBuffer:Buffer, indirectOffset:cpp.UInt64, maxDrawCount:cpp.UInt32, countBuffer:Buffer, countOffset:cpp.UInt64):Void
		@cpp kore_gpu_command_list_draw_indexed_indirect(@addr this, @addr indirectBuffer, indirectOffset, maxDrawCount, @addr countBuffer, countOffset);

	public inline function setViewport(x:Float, y:Float, width:Float, height:Float, minDepth:Float, maxDepth:Float):Void
		@cpp kore_gpu_command_list_set_viewport(@addr this, x, y, width, height, minDepth, maxDepth);

	public inline function setScissorRect(x:cpp.UInt32, y:cpp.UInt32, width:cpp.UInt32, height:cpp.UInt32):Void
		@cpp kore_gpu_command_list_set_scissor_rect(@addr this, x, y, width, height);

	public inline function setBlendConstant(color:Color):Void
		@cpp kore_gpu_command_list_set_blend_constant(@addr this, color);

	public inline function setStencilReference(reference:cpp.UInt32):Void
		@cpp kore_gpu_command_list_set_stencil_reference(@addr this, reference);

	public inline function beginOcclusionQuery(queryIndex:cpp.UInt32):Void
		@cpp kore_gpu_command_list_begin_occlusion_query(@addr this, queryIndex);

	public inline function endOcclusionQuery():Void
		@cpp kore_gpu_command_list_end_occlusion_query(@addr this);

	public inline function endRenderPass():Void
		@cpp kore_gpu_command_list_end_render_pass(@addr this);

	public inline function compute(workgroupCountX:cpp.UInt32, workgroupCountY:cpp.UInt32, workgroupCountZ:cpp.UInt32):Void
		@cpp kore_gpu_command_list_compute(@addr this, workgroupCountX, workgroupCountY, workgroupCountZ);

	public inline function computeIndirect(indirectBuffer:Buffer, indirectOffset:cpp.UInt64):Void
		@cpp kore_gpu_command_list_compute_indirect(@addr this, @addr indirectBuffer, indirectOffset);

	public inline function prepareRaytracingVolume(volume:RaytracingVolume):Void
		@cpp kore_gpu_command_list_prepare_raytracing_volume(@addr this, @addr volume);

	public inline function prepareRaytracingHierarchy(hierarchy:RaytracingHierarchy):Void
		@cpp kore_gpu_command_list_prepare_raytracing_hierarchy(@addr this, @addr hierarchy);

	public inline function updateRaytracingHierarchy(volumeTransforms:cpp.RawPointer<cpp.Void>, volumesCount:cpp.UInt32, hierarchy:RaytracingHierarchy):Void
		@cpp kore_gpu_command_list_update_raytracing_hierarchy(@addr this, volumeTransforms, volumesCount, @addr hierarchy);

	public inline function traceRays(width:cpp.UInt32, height:cpp.UInt32, depth:cpp.UInt32):Void
		@cpp kore_gpu_command_list_trace_rays(@addr this, width, height, depth);

	public inline function present():Void
		@cpp kore_gpu_command_list_present(@addr this);
}

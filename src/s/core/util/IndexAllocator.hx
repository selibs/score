package s.core.util;

@:include("kore3/util/indexallocator.h")
@:native("kore_index_allocator")
@:cpp.struct extern class $IndexAllocator {
	@:native("next_indices_index") public var nextIndicesIndex:cpp.UInt32;
	public var remaining:cpp.UInt32;
}

@:include("kore3/util/indexallocator.h")
@:cpp.api extern abstract IndexAllocator($IndexAllocator) {
	public static inline final SIZE = 10240;

	public inline function new()
		this = untyped __cpp__("kore_index_allocator{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$IndexAllocator>
		return cpp.RawPointer.addressOf(this);

	public inline function init():Void
		@cpp kore_index_allocator_init(@addr this);

	public inline function allocate():cpp.UInt32
		return @cpp kore_index_allocator_allocate(@addr this);

	public inline function free(index:cpp.UInt32):Void
		@cpp kore_index_allocator_free(@addr this, index);
}

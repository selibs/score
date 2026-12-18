package s.core.gpu;

@:include("kore3/gpu/api.h")
extern enum abstract API(Int) from Int to Int {
	var DIRECT3D11 = 0;
	var DIRECT3D12 = 1;
	var VULKAN = 2;
	var METAL = 3;
	var WEBGPU = 4;
	var OPENGL = 5;
	var KOMPJUTA = 6;
	var CONSOLE = 7;
}

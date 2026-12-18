package;

import s.core.Window;
import s.core.Color;
import s.core.Display;
import s.core.Display.DisplayMode;
import s.core.Error;
import s.core.Global;
import s.core.Image;
import s.core.Image.ImageFormat;
import s.core.Image.ImageReadCallbacks;
import s.core.Log;
import s.core.System;
import s.core.Video;
import s.core.audio.Audio;
import s.core.audio.Audio.AudioBuffer;
import s.core.framebuffer.Framebuffer;
import s.core.gpu.API;
import s.core.gpu.Buffer;
import s.core.gpu.CommandList;
import s.core.gpu.Device;
import s.core.gpu.Device.DeviceWishlist;
import s.core.gpu.GPU;
import s.core.gpu.Texture;
import s.core.gpu.TextureFormat;
import s.core.input.Gamepad;
import s.core.input.Keyboard;
import s.core.input.Mouse;
import s.core.io.FileReader;
import s.core.io.FileReader.FileType;
import s.core.io.FileWriter;
import s.core.math.Core;
import s.core.math.Matrix.Matrix3x3Tools;
import s.core.math.Matrix.Matrix4x4Tools;
import s.core.math.Quaternion.Quaternion;
import s.core.math.Random;
import s.core.math.Vector.Float2;
import s.core.math.Vector.Int2;
import s.core.mixer.Mixer;
import s.core.mixer.Mixer.MixerChannel;
import s.core.mixer.Sound;
import s.core.mixer.Sound.AudioFormat;
import s.core.mixer.SoundStream;
import s.core.network.Http;
import s.core.network.Http.HttpMethod;
import s.core.network.Socket;
import s.core.network.Socket.SocketFamily;
import s.core.network.Socket.SocketParameters;
import s.core.network.Socket.SocketProtocol;
import s.core.simd.Types.Float32x4;
import s.core.simd.Types.Int32x4;
import s.core.simd.Types.UInt32x4;
import s.core.threads.Event;
import s.core.threads.Fiber;
import s.core.threads.Mutex;
import s.core.threads.Semaphore;
import s.core.threads.Thread;
import s.core.threads.ThreadLocal;
import s.core.util.Align;
import s.core.util.CpuCompute;
import s.core.util.CpuComputeTypes.Float2x4;
import s.core.util.IndexAllocator;

class Main {
	static function main() {
		var w = Window.create(null, null);
		w.title = "A";
		System.applicationName = "A";
		var size = TextureFormat.byteSize(TextureFormat.RGBA8_UNORM);
		var buffer = new Buffer();
		buffer.setName("buffer");
		var texture = new Texture();
		texture.setName("texture");
		var list = new CommandList();
		list.setName("cmd");
		var wishlist:DeviceWishlist = {};
		var device = Device.create(wishlist);
		device.setName("gpu");
		device.waitUntilIdle();
		GPU.init(API.OPENGL);

		var color = Color.WHITE;
		Global.kickstart(0, null);
		Log.info("smoke");
		Error.affirm(true);

		Display.init();
		var displayMode:DisplayMode = {};
		displayMode.width = Display.count;

		var image = new Image();
		var callbacks = new ImageReadCallbacks();
		Image.formatSizeOf(ImageFormat.RGBA32);
		Image.sizeFromCallbacks(callbacks, null, "png");

		var video = new Video();
		video.update(System.time);

		var audioBuffer = new AudioBuffer();
		Audio.init();
		Audio.update();
		Mixer.mix(audioBuffer, 0);
		var sound:Sound = Sound.fromRawPointer(null);
		sound.volume = 1;
		var stream:SoundStream = SoundStream.fromRawPointer(null);
		stream.looping = false;
		var channel:MixerChannel = MixerChannel.fromRawPointer(null);
		channel.volume = 1;
		Sound.createFromBuffer(null, 0, AudioFormat.WAV);

		var reader = new FileReader();
		reader.open("a", FileType.ASSET);
		var writer = new FileWriter();
		writer.open("a");

		Keyboard.show();
		Mouse.setCursor(Mouse.LEFT);
		Gamepad.connected(0);

		var f2:Float2 = {x: 0, y: 0};
		var i2:Int2 = {x: 0, y: 0};
		var q:Quaternion = {x: 0, y: 0, z: 0, w: 1};
		Core.clamp(0, 0, 1);
		Random.init(1);
		Matrix3x3Tools.identity();
		Matrix4x4Tools.identity();
		CpuCompute.lengthF2X1(f2);
		var f32x4 = new Float32x4();
		var i32x4 = new Int32x4();
		var u32x4 = new UInt32x4();
		var f2x4 = new Float2x4();
		CpuCompute.lengthF2X4(f2x4);

		var socketParameters:SocketParameters = {};
		var socket = new Socket();
		socket.init();
		socket.set("localhost", 80, SocketFamily.IP4, SocketProtocol.TCP);
		socket.open(socketParameters);
		Http.request("localhost", "/", "", 80, false, HttpMethod.GET, "", null, null);

		var mutex = new Mutex();
		var event = new Event();
		var semaphore = new Semaphore();
		var thread = new Thread();
		var fiber = new Fiber();
		var local = new ThreadLocal();

		Framebuffer.init();
		Align.pow2(3, 4);
		var allocator = new IndexAllocator();
		allocator.init();
	}
}

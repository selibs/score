package s.core.network;

@:include("kore3/network/socket.h")
extern enum abstract SocketProtocol(Int) from Int to Int {
	var UDP = 0;
	var TCP = 1;
}

@:include("kore3/network/socket.h")
extern enum abstract SocketFamily(Int) from Int to Int {
	var IP4 = 0;
	var IP6 = 1;
}

@:include("kore3/network/socket.h")
@:native("kore_socket_parameters")
@:cpp.struct extern class $SocketParameters {
	@:native("non_blocking") public var nonBlocking:Bool;
	public var broadcast:Bool;
	@:native("tcp_no_delay") public var tcpNoDelay:Bool;
}

@:include("kore3/network/socket.h")
extern abstract SocketParameters($SocketParameters) {
	public inline function new()
		this = untyped __cpp__("kore_socket_parameters{}");

	@:from public static inline function fromStruct(value:{?nonBlocking:Bool, ?broadcast:Bool, ?tcpNoDelay:Bool}):SocketParameters {
		var parameters = new SocketParameters();
		untyped __cpp__("kore_socket_parameters_set_defaults({0})", parameters.toRawPointer());
		if (value.nonBlocking != null)
			parameters.nonBlocking = value.nonBlocking;
		if (value.broadcast != null)
			parameters.broadcast = value.broadcast;
		if (value.tcpNoDelay != null)
			parameters.tcpNoDelay = value.tcpNoDelay;
		return parameters;
	}

	@:to public inline function toRawPointer():cpp.RawPointer<$SocketParameters>
		return cpp.RawPointer.addressOf(this);

	public var nonBlocking(get, set):Bool;
	public var broadcast(get, set):Bool;
	public var tcpNoDelay(get, set):Bool;

	private inline function get_nonBlocking():Bool
		return this.nonBlocking;

	private inline function set_nonBlocking(value:Bool):Bool {
		this.nonBlocking = value;
		return value;
	}

	private inline function get_broadcast():Bool
		return this.broadcast;

	private inline function set_broadcast(value:Bool):Bool {
		this.broadcast = value;
		return value;
	}

	private inline function get_tcpNoDelay():Bool
		return this.tcpNoDelay;

	private inline function set_tcpNoDelay(value:Bool):Bool {
		this.tcpNoDelay = value;
		return value;
	}
}

@:include("kore3/network/socket.h")
@:native("kore_socket")
@:cpp.struct extern class $Socket {
	public var host:cpp.UInt32;
	public var port:cpp.UInt32;
	public var protocol:SocketProtocol;
	public var family:SocketFamily;
	public var connected:Bool;
}

@:include("kore3/network/socket.h")
extern abstract Socket($Socket) {
	public inline function new()
		this = untyped __cpp__("kore_socket{}");

	@:to public inline function toRawPointer():cpp.RawPointer<$Socket>
		return cpp.RawPointer.addressOf(this);

	public static inline function setDefaultParameters(parameters:SocketParameters):Void
		untyped __cpp__("kore_socket_parameters_set_defaults({0})", parameters.toRawPointer());

	public inline function init():Void
		untyped __cpp__("kore_socket_init({0})", toRawPointer());

	public inline function set(host:String, port:Int, family:SocketFamily, protocol:SocketProtocol):Bool
		return untyped __cpp__("kore_socket_set({0}, {1}.utf8_str(), {2}, {3}, {4})", toRawPointer(), host, port, family, protocol);

	public inline function destroy():Void
		untyped __cpp__("kore_socket_destroy({0})", toRawPointer());

	public inline function open(parameters:SocketParameters):Bool
		return untyped __cpp__("kore_socket_open({0}, {1})", toRawPointer(), parameters.toRawPointer());

	public inline function select(waittime:cpp.UInt32, read:Bool, write:Bool):Bool
		return untyped __cpp__("kore_socket_select({0}, {1}, {2}, {3})", toRawPointer(), waittime, read, write);

	public inline function bind():Bool
		return untyped __cpp__("kore_socket_bind({0})", toRawPointer());

	public inline function listen(backlog:Int):Bool
		return untyped __cpp__("kore_socket_listen({0}, {1})", toRawPointer(), backlog);

	public inline function accept(newSocket:Socket, remoteAddress:cpp.RawPointer<cpp.UInt32>, remotePort:cpp.RawPointer<cpp.UInt32>):Bool
		return untyped __cpp__("kore_socket_accept({0}, {1}, {2}, {3})", toRawPointer(), newSocket.toRawPointer(), remoteAddress, remotePort);

	public inline function connect():Bool
		return untyped __cpp__("kore_socket_connect({0})", toRawPointer());

	public inline function send(data:cpp.RawPointer<cpp.UInt8>, size:Int):Int
		return untyped __cpp__("kore_socket_send({0}, {1}, {2})", toRawPointer(), data, size);

	public inline function sendAddress(address:cpp.UInt32, port:Int, data:cpp.RawPointer<cpp.UInt8>, size:Int):Int
		return untyped __cpp__("kore_socket_send_address({0}, {1}, {2}, {3}, {4})", toRawPointer(), address, port, data, size);

	public inline function sendUrl(url:String, port:Int, data:cpp.RawPointer<cpp.UInt8>, size:Int):Int
		return untyped __cpp__("kore_socket_send_url({0}, {1}.utf8_str(), {2}, {3}, {4})", toRawPointer(), url, port, data, size);

	public inline function receive(data:cpp.RawPointer<cpp.UInt8>, maxSize:Int, fromAddress:cpp.RawPointer<cpp.UInt32>, fromPort:cpp.RawPointer<cpp.UInt32>):Int
		return untyped __cpp__("kore_socket_receive({0}, {1}, {2}, {3}, {4})", toRawPointer(), data, maxSize, fromAddress, fromPort);

	public static inline function urlToInt(url:String, port:Int):cpp.UInt32
		return untyped __cpp__("kore_url_to_int({0}.utf8_str(), {1})", url, port);
}

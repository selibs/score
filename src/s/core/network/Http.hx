package s.core.network;

extern enum abstract HttpMethod(Int) from Int to Int {
	var GET = 0;
	var POST = 1;
	var PUT = 2;
	var DELETE = 3;
}

@:include("kore3/network/http.h")
@:cpp.api extern class Http {
	public static inline function request(url:String, path:String, data:String, port:Int, secure:Bool, method:HttpMethod, header:String,
			callback:cpp.RawPointer<cpp.Void>, callbackData:cpp.RawPointer<cpp.Void>):Void
		untyped __cpp__("kore_http_request({0}.utf8_str(), {1}.utf8_str(), {2}.utf8_str(), {3}, {4}, {5}, {6}.utf8_str(), (kore_http_callback){7}, {8})",
			url, path, data, port, secure, method, header, callback, callbackData);
}

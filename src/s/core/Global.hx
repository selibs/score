package s.core;

@:include("kore3/global.h")
@:cpp.api extern class Global {
	public static inline function kickstart(argc:Int, argv:cpp.RawPointer<cpp.RawPointer<cpp.Char>>):Int
		return @cpp kickstart(argc, argv);
}

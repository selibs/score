package;

import project.TargetOptions;

class Project {
	public final name:String;
	public var icon:String;

	public var sources:Array<String> = [];
	public var shaders:Array<String> = [];
	public var flags:Array<String> = [];
	public var libs:Array<String> = [];

	public var targetOptions:TargetOptions = {};

	public function new(name:String = "New Project") {
		this.name = name;
	}

	public function build() {
		
	}
}

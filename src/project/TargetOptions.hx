package project;

typedef TargetOptions = {?android:Android, ?ios:IOS}

typedef Android = {
	?pack:String,
	?versionCode:Int,
	?versionName:String,
	?screenOrientation:String,
	?permissions:Array<String>,
	?installLocation:String,
	?metadata:Array<String>,
	?disableStickyImmersiveMode:Bool,
	?globalBuildGradlePath:String,
	?buildGradlePath:String,
	?proguardRulesPath:String,
	?customFilesPath:String
}

typedef IOS = {
	?bundle:String,
	?organizationName:String,
	?developmentTeam:String,
	?version:String,
	?build:String
}

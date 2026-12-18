package s.core.vr;

import s.core.math.Matrix.Matrix4x4;
import s.core.math.Quaternion.Quaternion;
import s.core.math.Vector.Float3;

@:include("kore3/vr/vr.h")
@:native("kore_tracking_origin")
@:native.prefix("KORE_TRACKING_ORIGIN_")
@:cpp.enum extern class $TrackingOrigin {
	var STAND;
	var SIT;
}

@:include("kore3/vr/vr.h")
@:native("kore_tracked_device")
@:native.prefix("KORE_TRACKED_DEVICE_")
@:cpp.enum extern class $TrackedDevice {
	var HMD;
	var CONTROLLER;
	@:native("VIVE_TRACKER") var ViveTracker;
}

@:include("kore3/vr/vr.h")
@:native("kore_vr_pose")
@:cpp.struct extern class $VRPose {
	public var orientation:Quaternion;
	public var position:Float3;
	public var eye:Matrix4x4;
	public var projection:Matrix4x4;
	public var left:Float;
	public var right:Float;
	public var bottom:Float;
	public var top:Float;
}

@:include("kore3/vr/vr.h")
@:native("kore_vr_pose_state")
@:cpp.struct extern class $VRPoseState {
	public var vrPose:VRPose;
	public var angularVelocity:Float3;
	public var linearVelocity:Float3;
	public var angularAcceleration:Float3;
	public var linearAcceleration:Float3;
	public var trackedDevice:TrackedDevice;
	public var isVisible:Bool;
	public var hmdPresenting:Bool;
	public var hmdMounted:Bool;
	public var displayLost:Bool;
	public var shouldQuit:Bool;
	public var shouldRecenter:Bool;
}

@:include("kore3/vr/vr.h")
@:native("kore_vr_sensor_state")
@:cpp.struct extern class $VRSensorState {
	public var pose:VRPoseState;
}

@:include("kore3/vr/vr.h")
@:cpp.api extern class VR {
	public static inline function init(hinst:cpp.RawPointer<cpp.Void>, title:String, windowClassName:String):cpp.RawPointer<cpp.Void>
		return @cpp kore_vr_init(hinst, @ccs title, @ccs windowClassName);

	public static inline function begin():Void
		@cpp kore_vr_begin();

	public static inline function beginRender(eye:Int):Void
		@cpp kore_vr_begin_render(eye);

	public static inline function endRender(eye:Int):Void
		@cpp kore_vr_end_render(eye);

	public static inline function getSensorState(eye:Int):VRSensorState
		return @cpp kore_vr_get_sensor_state(eye);

	public static inline function getController(index:Int):VRPoseState
		return @cpp kore_vr_get_controller(index);

	public static inline function warpSwap():Void
		@cpp kore_vr_warp_swap();

	public static inline function updateTrackingOrigin(origin:TrackingOrigin):Void
		@cpp kore_vr_update_tracking_origin(origin);

	public static inline function resetHmdPose():Void
		@cpp kore_vr_reset_hmd_pose();

	public static inline function shutdown():Void
		@cpp kore_vr_ovr_shutdown();
}

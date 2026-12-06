/*
 * Surveillance Quadrotor Drone — aggregator: instance, requirements and their satisfaction.
 */
package SurveillanceDrone {
	doc /* Root package for a broad surveillance-drone teaching example. */

	private import SurveillanceDronePorts::*;
	private import SurveillanceDroneStructure::*;
	private import SurveillanceDroneBehavior::*;
	private import SurveillanceDroneRequirements::*;

	part droneInstance : SurveillanceQuadrotorDrone;

	package DroneRequirements {
		doc /* The requirements this drone design is claimed to meet. */
		requirement endurance : EnduranceReq;
		requirement maxAltitude : MaxAltitudeAGLReq;
		requirement windTolerance : WindToleranceReq;
		requirement videoLatency : VideoLatencyReq;
		requirement failsafe : FailsafeReq;
		requirement geofencing : GeofencingReq;
		requirement remoteId : RemoteIDReq;
		requirement gimbalPanTilt : GimbalPanTiltReq;
		requirement controlModes : ControlModesReq;
		requirement operatingTemperature : OperatingTempReq;
	}

	satisfy DroneRequirements::endurance by droneInstance;
	satisfy DroneRequirements::maxAltitude by droneInstance;
	satisfy DroneRequirements::windTolerance by droneInstance;
	satisfy DroneRequirements::videoLatency by droneInstance.communication;
	satisfy DroneRequirements::failsafe by droneInstance.flightControl.flightController;
	satisfy DroneRequirements::geofencing by droneInstance.flightControl;
	satisfy DroneRequirements::remoteId by droneInstance;
	satisfy DroneRequirements::gimbalPanTilt by droneInstance.gimbal;
	satisfy DroneRequirements::controlModes by droneInstance.flightControl.flightController;
	satisfy DroneRequirements::operatingTemperature by droneInstance;
}

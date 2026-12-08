package DroneViews {
	private import StandardViewDefinitions::*;
	private import SurveillanceDrone::*;
	private import SurveillanceDroneBehavior::*;

	view structure : GeneralView {
		doc /* Structure only: parts and ports on droneInstance. */
		expose SurveillanceDrone::droneInstance;
		filter @SysML::PartUsage or @SysML::PartDefinition
			or @SysML::PortUsage or @SysML::PortDefinition;
	}

	view connections : InterconnectionView {
		expose SurveillanceDrone::droneInstance;
	}

	view flightModeStateMachine : StateTransitionView {
		doc /* Flight modes, operator selection, and failsafe transitions. */
		expose SurveillanceDroneBehavior::FlightModeStateMachine;
	}

	view missions : GeneralView {
		doc /* The missions the drone flies, in use-case notation: the operator and the drone. */
		expose SurveillanceDroneRequirements::PatrolOverwatch;
		expose SurveillanceDroneRequirements::PointOfInterestOrbit;
		expose SurveillanceDroneRequirements::FollowTarget;
		expose SurveillanceDroneRequirements::Inspection;
		expose SurveillanceDroneRequirements::Search;
		expose SurveillanceDroneRequirements::ReturnToLaunchLanding;
	}

	view requirementsTable : GeneralView {
		doc /* The drone's requirements as an editable table. */
		expose SurveillanceDrone::DroneRequirements::*;
		render Views::asElementTable;
	}

	view satisfaction : GridView {
		doc /* Which part of the drone satisfies which requirement; double-click a cell to edit. */
		expose SurveillanceDrone::DroneRequirements::**;
		expose SurveillanceDrone::droneInstance;
		render Spec42ViewRenderings::asSatisfactionMatrix;
	}

}

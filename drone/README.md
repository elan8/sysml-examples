# Surveillance Quadrotor Drone

This is the broadest example in the repository. It is meant as a worked example for learners who already understand the smaller models and want to see how the same patterns scale to a more complex system description.

Use this example when you want to evaluate how `spec42` helps navigate a larger model with multiple subsystems, interfaces, requirements, and behavior views.

## Purpose

Model a surveillance quadrotor UAV with flight control, sensors, gimbal, camera payload, communication links, and onboard power distribution.

## Try It With Spec42

From the repository root:

```bash
spec42 check drone/
```

In VS Code, open `SurveillanceDrone.sysml` and `Views.sysml`; the Model Explorer and Visualizer are especially useful for moving through the subsystem structure.

## What This Example Demonstrates

- decomposition of a larger system into airframe, propulsion, flight control, gimbal, payload, communication, and power
- a wider set of ports, requirements, use cases, mission actions, and flight-mode behavior than the smaller examples
- a learner-friendly bridge from simple examples to a richer system-of-interest narrative
- ISQ/SI quantity types for mass, length, time, force, power, charge, current, angles, and angular rate
- separate views for structure (`GeneralView`) and behavior (`StateTransitionView`)
- a take-off mass rolled up from each subsystem's mass, which Spec42 evaluates in the editor
- the missions as use cases with standard notation, and the requirements as a table and a satisfaction matrix

The corresponding views in `Views.sysml` are:

- `structure` (`GeneralView`) — `droneInstance` with part/port filter (no state machines)
- `connections` (`InterconnectionView`) — subsystem and power wiring
- `flightModeStateMachine` (`StateTransitionView`) — `FlightModeStateMachine` behavior definition
- `missions` (`GeneralView`) — the six missions as use cases, with the operator and the drone
- `requirementsTable` (`GeneralView`, rendered as an element table) — the drone's requirements
- `satisfaction` (`GridView`, rendered as a satisfaction matrix) — which requirements `droneInstance` satisfies

## Requirement And Quantity Patterns

The requirement definitions are reusable types. The aggregator names a requirement usage of
each in the `DroneRequirements` package, so that tables, matrices and later verification can
refer to it, and asserts its satisfaction by a concrete part:

```sysml
requirement endurance : EnduranceReq;
satisfy DroneRequirements::endurance by droneInstance;
```

For a one-off claim, an anonymous usage is the shorter equivalent:
`satisfy requirement : EnduranceReq by droneInstance;`.

The `satisfy endurance` form references a requirement usage. `EnduranceReq` is a
definition, so it belongs after the typing operator `:`. These satisfaction assertions
express the intended design claim; they do not provide test or analysis evidence.

In `PowerPort`, `out power :> electricPower;` subsets the ISQ quantity feature and inherits
its power value type. `electricPower` is an attribute usage, so `: electricPower` would
incorrectly use a feature as a type. The port's `maxCurrent` is a default value so individual
power ports can redefine it for their loads.

## Modelling In Spec42

This walkthrough needs Spec42 0.65 or later. Open the `drone` folder in VS Code. The model is
changed in the SysML text; the Views panel draws it, and every view, table and matrix follows each
edit once analysis finishes.

1. **See the computed mass.** In `SurveillanceDroneStructure.sysml`, each subsystem declares
   its `mass`; `Propulsion` and `Power` add up their parts, and `SurveillanceQuadrotorDrone`
   adds up the subsystems in `totalMass`. The editor shows each computed value next to its
   expression: 0.42 kg, 0.655 kg, and a take-off mass of 2.295 kg. Select `droneInstance` and
   the Feature Inspector lists the values it inherits, such as `totalMass = 2.295 [kg]`. Change a
   subsystem's mass and the totals follow.
2. **View the missions.** Run **Spec42: Open Views** and pick `missions`: each use case with the
   pilot as its actor and the drone as its subject.
3. **Add a requirement.** In `SurveillanceDrone.sysml`, add
   `requirement <R11> maxTakeoffMass : EnduranceReq;` to `DroneRequirements` (any requirement
   definition will do for the walkthrough). Open `requirementsTable`: the new row is there.
4. **Satisfy it.** Add `satisfy DroneRequirements::maxTakeoffMass by droneInstance;` next to the
   other `satisfy` statements. Open `satisfaction`: the requirement is a row with a filled cell
   under `droneInstance`.
5. **Create a view.** Put the cursor anywhere in `part power : Power;` inside
   `SurveillanceQuadrotorDrone` and run **Create View...** from the editor's context menu. Choose
   *Interconnection View*: Spec42 declares `powerConnections` after the drone definition and opens
   it, showing the battery, the power distribution and the connection between them.
6. **Commit.** `git diff` shows the requirement, the `satisfy` and the view as plain SysML text.

## What Is Intentionally Simplified

- many domain concepts are modeled at sketch level to keep the model readable across files
- interfaces often use simple value types where a stricter model would introduce richer domain types
- telemetry, C2, and camera command ports still use `String` where a product model would use structured messages or enums
- the mission actions are intentionally lightweight and illustrative rather than a detailed executable workflow
- the requirements are not intended to be a complete or authoritative drone architecture

## What To Inspect In The Model

- `SurveillanceQuadrotorDrone` in `SurveillanceDroneStructure.sysml` for system structure and main connections
- `FlightControlAndSensing` for subsystem decomposition
- the named requirements and `satisfy` usages in `SurveillanceDrone.sysml`
- the `mass` attributes and the `totalMass` roll-up in `SurveillanceDroneStructure.sysml`
- the mission action definitions in `SurveillanceDroneBehavior.sysml`
- `FlightModeStateMachine` as a larger state-oriented example

## Known Limitations

- this is the broadest and least formalized example in the repo and should be read as a worked teaching model rather than a polished reference architecture
- several behaviors and interfaces favor readability over strict typing or exhaustive completeness
- power, sensing, autonomy, and regulation topics are deliberately compressed into a compact model

## Validation And Tooling Notes

- expected use: an advanced worked example to inspect after the smaller models
- validation stance: `spec42 check drone/` should load cleanly with no intended diagnostics
- if your tool is sensitive to advanced action or state notation, preserve the top-level teaching structure and simplify locally as needed

## Files

| File | Purpose |
|------|---------|
| [SurveillanceDrone.sysml](SurveillanceDrone.sysml) | Instance, named requirements, `satisfy` — start here |
| [SurveillanceDronePorts.sysml](SurveillanceDronePorts.sysml) | Motor, sensor, telemetry, power, and C2 interfaces |
| [SurveillanceDroneStructure.sysml](SurveillanceDroneStructure.sysml) | Subsystems, decomposition, connections, mass roll-up |
| [SurveillanceDroneBehavior.sysml](SurveillanceDroneBehavior.sysml) | Mission actions and `FlightModeStateMachine` |
| [SurveillanceDroneRequirements.sysml](SurveillanceDroneRequirements.sysml) | Requirements, use cases, parametrics |
| [Views.sysml](Views.sysml) | Structure, interconnection, state-transition, use-case, table and matrix views |

## Walkthrough

Read the model in this order:

1. `SurveillanceDrone.sysml` — `droneInstance` and `satisfy` relations
2. `SurveillanceDronePorts.sysml` — typed interfaces
3. `SurveillanceDroneStructure.sysml` — `SurveillanceQuadrotorDrone` and subsystem wiring
4. `SurveillanceDroneBehavior.sysml` — mission actions and `FlightModeStateMachine`
5. `SurveillanceDroneRequirements.sysml` — requirements and use cases
6. `Views.sysml` — `structure`, `connections`, `flightModeStateMachine`, `missions`, `requirementsTable`, and `satisfaction`

# ME4322 Lab 3: Bathroom Scale Dynamic Model

MATLAB model of a mechanical (dial) bathroom scale. The levers, springs, masses
and friction of the scale are lumped into a single rotational system at the
dial's pinion:

```
J_eq * θ'' + B_eq * θ' + K_eq * θ = T_eq
```

The script solves this equation symbolically for a step load (200 lb by
default) and plots the dial angle over time.

## Files

| File | Purpose |
|---|---|
| `Lab3_maine.m` | Main script: sets the measured inputs, calls the lumping functions, solves the ODE with `dsolve`, and plots the dial angle |
| `equivilantmass.m` | Equivalent inertia `J_eq` at the pinion (rack, levers, small pivot rod, dial disk, washer) |
| `springequivilant.m` | Equivalent torsional stiffness `K_eq` from the three helical springs, `k = G d^4 / (8 Dm^3 n)` |
| `damperequivilant.m` | Equivalent damping `B_eq` from the friction at the plate corners, the long-lever ends and the rack |
| `equivilantforce.m` | Equivalent torque `T_eq` on the pinion from the load on the platform (1/4 per corner) |
| `PRoblem.m` | Separate practice calculation (constant-force kinematics), not part of the scale model |

## How the lumping works

Each element is referred through the lever chain to the pinion:

- **Springs, masses and dampers** scale with the **square** of the lever ratio.
- **Forces** scale with the **first power** of the lever ratio.
- Rack-to-pinion conversion uses the pinion pitch radius
  `R = 10 × 0.165 cm / (2π)` (10 teeth, 1.65 mm rack pitch).

Lever lengths `l1` to `l6` (cm) are the same in every function and are
defined at the top of each file.

## Units

All inputs are in **grams and centimeters** (spring wire `G` in GPa).

| Quantity | Units |
|---|---|
| `J_eq` | kg·m·cm |
| `K_eq` | N·cm/rad |
| `B_eq` | N·cm·s/rad |
| `T_eq` | N·cm |

These are consistent, so the solution `θ(t)` is in radians. The plot converts
it to degrees.

## Running

Open MATLAB in this folder and run:

```matlab
Lab3_maine
```

You need the **Symbolic Math Toolbox** (`syms`, `dsolve`). The script prints
the inertia, stiffness, damping, damping ratio and steady-state dial angle, then
plots the dial angle from 0 to 2 s.

## Tuning damping

`B1`, `B2`, `B3` in `Lab3_maine.m` are estimated friction values. The comments
in the main script show how to get `B` from the real scale's response
instead, using either the settling time or the percent overshoot.

# Modeling for the drivetrain

Works out what the cart's drive motors must deliver (torque, speed, power) from its weight, wheel size, slope and
speed, so a motor is chosen from numbers instead of a guess.

- **The method, step by step:** [docs/01_drivetrain_math.md](docs/01_drivetrain_math.md)
- **The calculator:** `matlab/run_demand_calculator/run_demand_calculator.m`

## Run it

Open `matlab/run_demand_calculator/run_demand_calculator.m` in MATLAB and press Run. It asks for each number; press
Enter to keep the value in brackets. The defaults are the current cart: 55 lb loaded (a planning number, nothing is
weighed yet), two driven wheels of 200 mm, and the goBILDA 5204 at 71.2:1.

With the defaults it prints 1.13 N·m per wheel at 1.64 mph on the 3 degree slope measured on campus. On a 1:12 curb
ramp (4.76 degrees) it is 1.51 N·m, about 16 % of the 5204's 9.18 N·m stall torque.

## Status

| Phase in the method | State |
| --- | --- |
| 1 and 2: constants, and what each motor must deliver | in the calculator |
| 3: checking a motor's speed, current and efficiency under load | described, code not here yet |
| 4: comparing G/r ratios | described, code not here yet |

The model covers slopes and rolling, not climbing a lip or a kerb edge, which needs much more torque for a moment.

License: Apache-2.0.

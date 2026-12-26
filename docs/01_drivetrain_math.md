Instead of making 'darts to the wall' kind of guesses that leave us vulnerable to unexpected problems, I created a parametric model that allows us to assess a motors specs against the required specs to achieve mission targets.
I used the following methodology and workflow to mathematically determine the best possible motor and wheel options. the model includes 4 phases
```mermaid
flowchart LR
    A[Given Fixed Constants] --> B[Motor/Wheel Demands]
    B --> C[Apply Motor Options]
    C --> D[G/r ratio]
```

Phase 1: Fixed constansts

This stage locks down the non-negotiable boundary conditions of the problem before looking at any motor. 
 There are 3 types of variables.
1. Mission targets: 1.5 mph bot speed, 9lbs carrying capacity
2. immutable environmental: gravitational acceleration ($g$), rolling resistance ($C_{rr}$), and the maximum continuous campus incline ($3^\circ$)
3. Assumptions: 20 lbs rover weight ( a higher estimate to account for buffer )

.

Most of the variables in Phase 1 were very easy to come to, well, except the max incline was a bit tricky. 
I had originally chosen $15^\circ$ from a full guess. 
To get a more accurate number, I decided to measure the floor on the steepest paths from SULB to gyte. 
Thanks to Phyphox, an app created by RWTH Aachen University, 
I was able to turn my phone's built-in 3-axis accelerometer into a digital inclinometer. 
The app simply reads the direction of gravity relative to my phone's axes, 
to directly measure campus sidewalks and ramps.

.

.

Phase 2: Motor/Wheel Demands

Using only the constants from Stage A, I can translate linear ground physics into 
the exact rotational requirements of a given motor. 
First, you calculate the total force needed 
to overcome gravity along the slope and rolling drag 
($F_{\text{total}} = F_{\text{gravity}} + F_{\text{rolling}}$). 

Then, for a given wheel radius ($r$), you map that linear force and target speed 
into what each motor axle must actually deliver:    required torque ($\tau_{\text{req}} = \frac{F_{\text{total}} \cdot r}{N_{\text{motors}}}$) and required rotational      speed ($\text{RPM}_{\text{req}}$).

.

.

.

Stage 3: Motor Speed Evaluation
.

Here is where candidate hardware datasheets get tested against the demands from Stage B
.
Using standard DC motor equations, 
First, one must check operating speed under load ($\omega_m$) to confirm the motor can actually hit your target ground speed. motors that are unable to reach this speed will be eliminated.
.

($\omega_m$) refers to ($rad/s$)

Stage 3.1: Motor Efficiency Comparison
.


For every motor that passes, you calculate its operating current ($I_m$) and electrical efficiency ($\eta = \frac{\tau_{\text{req}} \cdot \omega_m}{V_{\text{nom}} \cdot I_m}$), allowing you to rank candidates side by side based on efficiency.

($I_m$) refers to the amount current that's required in order for a given motor to meet the torque demands of Stage 2 and ultimately reach the target values of stage 1
.

Maybe you're wondering "what the heck is electrical efficiency?" 


Well hear this...
mathematically its, $$\eta = \frac{P_{\text{mech}}}{P_{\text{elec}}} = \frac{\tau_{\text{req}} \cdot \omega_m}{V_{\text{nom}} \cdot I_m}$$
In plain speak, this just refers to 
how much mechanical power ($W$) can be exerted per unit of electrical power ($W$)
.

.

Stage 4: Discovery of the $G/r$ Ratio
When you sweep different gear ratios ($G$) and wheel radii ($r$) within the same bare-motor family,
a very interesting discovery emerges: 
keeping the ratio $G/r$ constant keeps the *same* motor's internal operating point!

Scaled pairs with the same $G/r$ yield virtually identical electrical efficiency, current draw, top speed, ground-level encoder resolution, and dynamic acceleration balance—effectively turning $G/r$ into a single tuning dial that separates electrical sizing from mechanical wheel packaging.


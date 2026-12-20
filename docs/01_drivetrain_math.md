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
Phase 2: Motor/Wheel Demands

    Using only the constants from Stage A, I can translate linear ground physics into
    the exact rotational requirements of a given motor. First, you calculate the total tractive force needed to overcome    gravity along the slope and rolling drag ($F_{\text{total}} = F_{\text{gravity}} + F_{\text{rolling}}$). Then, for a        given wheel radius ($r$), you map that linear force and target speed into what each motor axle must actually deliver:    required torque ($\tau_{\text{req}} = \frac{F_{\text{total}} \cdot r}{N_{\text{motors}}}$) and required rotational         speed ($\text{RPM}_{\text{req}}$).

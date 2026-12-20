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
    2. immutable environmental: 9.8 gravitational acceleration (g), 0.02 rolling resistance (Crr), and max incline (3 degrees)
    3. Assumptions: 20 lbs rover weight ( a higher estimate to account for buffer )

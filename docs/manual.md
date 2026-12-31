# Manual

How to use KalmanFilterer.

A Kalman filter estimates the real state of a system from noisy measurements.
In KalmanFilterer, you simulate such a system, let a Kalman filter
estimate its state and see how well it does.

## Quick start

1. Start KalmanFilterer and click 'Start' in the menu
2. The first example, 'Constant voltage', is run directly
   and its graphs are shown

![The graphs](manual/graphs.png)

In a graph, you can see for each timestep:

- Blue: the real value
- Green: the measured value, which has noise
- Red: what the Kalman filter predicts
- Black: the input given to the system

The better the Kalman filter works, the closer red is to blue.

## Try another example

1. At the left, at 'Examples', pick an example,
   such as 'Cannonball' or 'Spring'
2. Click 'Load example'
3. Click 'Start' at the top left

The first tab, 'Context', explains the example.
If its text is not shown at 'Rendered HTML', click 'Plaintext HTML'.

## Change an experiment

At the left are all parameters of the experiment. After each change,
click 'Start' to run the experiment again.

- 'Timesteps': how long the simulation takes
- 'States', with the buttons 'Add' and 'Remove':
  the values that describe the system, for example a position and a velocity
- 'Input': what is done to the system
- 'Kalman filter parameters': what the Kalman filter assumes about the system
- The parameters of the white noise system, below these:
  how the system really behaves

The last two may differ. For example, give the Kalman filter
an initial state estimate that is wrong
and see how quickly it finds the real value.

Use 'Save as' to save an experiment to a file and 'Load from' to load it again.

## What is shown

Use the checkboxes at the top left to pick what is shown after a run.

### Calculation

All steps of the Kalman filter, for each timestep.

![The calculation](manual/calculation.png)

This tab is empty at first, as 'Show calculation' is switched off.
Before you switch it on, set 'Timesteps' to a low number, such as 5:
it is very slow for the 1000 timesteps of the examples.

### Graphs

One graph per state. Use 'Save graphs to file' to save these.

### Statistics

The average squared error for each state: the average
of the squared difference between the predicted and the real value.
The lower, the better the Kalman filter works.

![The statistics](manual/statistics.png)

### Table

All values that are in the graphs, as numbers.

![The table](manual/table.png)

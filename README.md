# Lab 11 - Counters and Dividers


In this lab, we learned how to make clock dividers from two types of counters.


## Rubric


| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |


## Summary
In this lab, we implemented a modulo counter and a ripple counter using our flip-flops and ripple adders from previous labs
## Lab Questions


### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
output flips once when the counter hits its max value.
You need two flips to make a full cycle, which doubles the time


### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
The ring counter needs a 1 to flipflop, but without an initial 1, all flipflops load 1 on the first clock, so the continuing clocks can work as expected.


### 3 - What width of ring counter would you use to get to an output of ~1KHz?
100,000,000 Hz ÷ N ≈ 1,000 Hz
N ≈ 100,000


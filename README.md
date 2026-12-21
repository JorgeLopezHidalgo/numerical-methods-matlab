# 🧮 Numerical Methods & Control (MATLAB)

MATLAB work from my engineering courses at UNAM: the numerical methods I implemented by hand in 2021, and the control-systems analysis I did later with transfer functions and Simulink.

## 2021: Numerical Analysis ([`2021-numerical-analysis`](2021-numerical-analysis))

| Folder | Methods implemented |
|---|---|
| [`root-finding`](2021-numerical-analysis/root-finding) | Bisection, false position (regula falsi), fixed point, Newton-Raphson, secant |
| [`linear-systems`](2021-numerical-analysis/linear-systems) | LU factorization (Doolittle and Crout), Jacobi iteration, power method for eigenvalues |
| [`differential-equations`](2021-numerical-analysis/differential-equations) | Euler, improved Euler, Heun (including systems of ODEs), Runge-Kutta 3rd and 4th order, shooting method for boundary-value problems |
| [`projects`](2021-numerical-analysis/projects) | Course projects combining the methods above, with result plots |
| [`homework`](2021-numerical-analysis/homework) | Smaller assignments |

## 2022: Modeling ([`2022-modeling`](2022-modeling))

Step response of a first-order system.

## 2023: Automatic Control ([`2023-control-systems`](2023-control-systems))

Transfer-function analysis (poles, zeros, Bode, Nyquist, root locus, step response) and a **Simulink** model of the controlled system.

## How to run

Open the folder in MATLAB and run any script. The project scripts call the method functions in the same folder.

> Comments are in Spanish, my native language. The same Newton-Raphson method is also implemented in C# in [csharp-practice](https://github.com/JorgeLopezHidalgo/csharp-practice).

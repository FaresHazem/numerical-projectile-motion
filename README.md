# Numerical Simulation and Optimization of Projectile Motion

[![MATLAB](https://img.shields.io/badge/Language-MATLAB-blue)](https://www.mathworks.com/products/matlab.html) [![PDF](https://img.shields.io/badge/Report-PDF-red)](project_report.pdf)


This repository contains a complete project on **numerical simulation and optimization of projectile motion**. It includes theoretical derivation, MATLAB simulations, error analysis, and launch angle optimization under linear and quadratic air resistance.

---

## 📘 Project Overview

The objectives of this project are:

* Formulate the equations of motion for projectile motion:

  * Without air resistance
  * With **linear drag**
  * With **quadratic drag**
* Implement numerical solvers:

  * Explicit Euler method
  * Classical fourth-order Runge–Kutta (RK4)
* Compare numerical results with analytical solutions (no air resistance)
* Perform **error analysis** between numerical and analytical solutions
* Numerically optimize the **launch angle** for:

  * Maximum horizontal range
  * Maximum vertical height
* Visualize trajectories, errors, and optimization results

---

## 📂 Repository Structure

```
├── images/
│   ├── euler_method_error_no_air_resistance.png
│   ├── maximum_height_vs_launch_angle_quadratic_drag.png
│   ├── range_vs_launch_angle_quadratic_drag.png
│   ├── rk4_method_error_no_air_resistance.png
│   ├── trajectory_euler_linear.png
│   ├── trajectory_euler_quadratic.png
│   ├── trajectory_rk4_linear.png
│   └── trajectory_rk4_quadratic.png
│
├── matlab-scripts/
│   ├── error_euler_analytical.m
│   ├── error_rk4_analytical.m
│   ├── optimize_angle_max_height.m
│   ├── optimize_angle_range.m
│   ├── projectile_euler_linear.m
│   ├── projectile_euler_quadratic.m
│   ├── projectile_rk4_linear.m
│   └── projectile_rk4_quadratic.m
│
└── project_report.pdf
```

---

## 📄 Project Report

The full theoretical derivation, numerical demonstrations, results, and discussions are provided in:

**`project_report.pdf`**

The report includes:

* Mathematical formulation of projectile motion models
* Manual step-by-step demonstrations of Euler and RK4
* Numerical simulations and trajectory plots
* Error analysis against analytical solutions
* Numerical optimization of launch angle with air resistance

### Preview of Key Figures

| Figure                                                                       | Description                                     |
| ---------------------------------------------------------------------------- | ----------------------------------------------- |
| ![Euler Linear](images/trajectory_euler_linear.png)                          | Euler method with linear drag                   |
| ![RK4 Quadratic](images/trajectory_rk4_quadratic.png)                        | RK4 method with quadratic drag                  |
| ![Error Euler](images/euler_method_error_no_air_resistance.png)              | Euler error vs analytical solution              |
| ![Range vs Angle](images/range_vs_launch_angle_quadratic_drag.png)           | Range vs launch angle (quadratic drag)          |
| ![Height vs Angle](images/maximum_height_vs_launch_angle_quadratic_drag.png) | Maximum height vs launch angle (quadratic drag) |

---

## 🧮 MATLAB Scripts

All simulations and plots in the report were generated using MATLAB.

### Trajectory Simulation

* `projectile_euler_linear.m`
* `projectile_euler_quadratic.m`
* `projectile_rk4_linear.m`
* `projectile_rk4_quadratic.m`

### Error Analysis (No Air Resistance)

* `error_euler_analytical.m`
* `error_rk4_analytical.m`

### Launch Angle Optimization (Quadratic Drag)

* `optimize_angle_range.m`
* `optimize_angle_max_height.m`

Each script is self-contained and can be executed independently.

---

## 📊 Results

* Euler vs RK4 comparison shows higher accuracy of RK4.
* Quadratic drag significantly reduces range at higher launch angles.
* Numerical optimization finds:

  * **Max range:** 18.28 m at 37°
  * **Max height:** 11.11 m at 90°

---

## ⚙️ Requirements

* MATLAB (R2020a or later recommended)
* No additional toolboxes required

---

## 🎓 Academic Context

* **Course:** Numerical Methods and Algorithms
* **Level:** Master’s
* **Author:** Fares Hazem

This repository is intended for educational and academic use.

---

## 📌 Notes

* Physical parameters (mass, drag coefficients, time step) can be modified in MATLAB scripts.
* Quadratic drag optimization is performed using a **parameter sweep** due to lack of closed-form solutions.

---

## 📜 License

This project is provided for academic and educational purposes. You may study, modify, and reuse the code with proper attribution.

---

## 🚀 How to Run

1. Open MATLAB.
2. Navigate to `matlab-scripts/` folder.
3. Run any script, e.g. `projectile_rk4_quadratic.m`, to generate figures.
4. Check `images/` for exported plots.
5. Open `project_report.pdf` for the full report.
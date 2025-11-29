# Furuta Inverted Pendulum – Digital Twin & Real-Time Control

This repository contains all files related to the implementation and experimentation of a **Furuta (Rotary) Inverted Pendulum**, including digital twin simulations and real-time control.

---

## Overview

The project focuses on modeling, simulation, and control of a rotary inverted pendulum system. It includes the design and implementation of several **control strategies**:

- **MPC (Model Predictive Control)**
- **SMC (Sliding Mode Control)**
- **Fraccionary Controllers**
- **Swing-up strategies**
- **Optimal and predictive control methods**

Both **digital twin simulations** and **real-time implementations** are provided, allowing testing of the control strategies in a virtual environment before deployment on the real system.

Additionally, **Genetic Algorithms** are applied for **automatic tuning of controller parameters**, optimizing system performance.

---

## Contents

- `REAL_TIME/` – Real-time control scripts:
  - `FRACCIONAL` – Fractional controllers for real-time implementation
  - `MAS_REGULADORES` – Additional control strategies
  - `MODELADO_OBSERVACION` – System modeling and observer design
  - `OPTIMO` – Optimal controllers
  - `PREDICTIVO` – Predictive control implementations

- `SIMULATION/` – Digital twin and simulation files:
  - `ALGORITMOS_GENETICOS` – Genetic algorithm-based tuning
  - `FRACCIONAL` – Fractional controllers in simulation
  - `OPTIMO` – Optimal controllers
  - `PREDICTIVO` – Predictive controllers
  - `SIMULADOR` – General simulation environment
  - `SMC` – Sliding mode control simulations
  - `SWING_UP` – Swing-up strategies

---

## Features

- Simulation of the Furuta pendulum using a **digital twin**.  
- Implementation of multiple control strategies (MPC, SMC, Fractional, Optimal, Predictive) in both **simulation and real-time**.  
- Automated controller tuning using **Genetic Algorithms**.  
- Real-time control experiments with observer-based feedback.  

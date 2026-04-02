# Fuzzy PID Controller with Nonlinear Control Surface

##  Overview
This project focuses on the design and implementation of a **fuzzy PID controller** for a given dynamic system, starting from a conventionally tuned PID controller and extending it with a **nonlinear fuzzy control surface**.

The goal was to:
- Design a baseline PID controller using the Ziegler–Nichols method  
- Transform (fuzzify) the classical PID into an equivalent fuzzy structure  
- Introduce nonlinearity through a fuzzy inference system  
- Improve system performance via manual parameter tuning  

---

##  System Description
The controlled plant is a **second-order linear system with time delay**:

- Transfer function:
  
  G(s) = 0.05 / (s² + 0.1s + 0.01) · e^{-2s}

- Constraints:
  - Reference signal: r ∈ [-20, 20]
  - Control signal: u ∈ [-10, 10]

---

##  Control Design Approach

### 1. Classical PID (Ziegler–Nichols)
A baseline PID controller was designed using the **Ziegler–Nichols tuning method**:

- Critical gain: Kcr ≈ 1.038  
- Critical period: Tcr ≈ 26.5 s  

Resulting PID parameters:
- Kp = 0.623  
- Ti = 13.25 s  
- Td = 3.31 s  

This controller serves as the **starting point** for fuzzy design.

---

### 2. Fuzzification of PID
The classical PID controller is transformed into a **fuzzy PID structure** using:

- Inputs:
  - Error (e)
  - Derivative of error (de)

- Output:
  - Control signal (u)

Scaling parameters are derived from the original PID parameters to ensure **equivalent behavior** before introducing nonlinearity.

---

### 3. Nonlinear Fuzzy Control Surface

A nonlinear (“steep”) fuzzy control surface is constructed by modifying the rule base of a conventional fuzzy PID controller.

Key design characteristics:

- Only **four corner rules** are used (rules 1, 3, 7, and 9)
- The **central rule (e = 0, de = 0)** is intentionally omitted
- Input membership functions are defined as **segments of sinusoidal functions**

 *Control Surface:*
![Control Surface](./results/control_surface.png)

#### Effect of this design:
- The absence of the central rule increases the **local gain around the origin**
- The control surface becomes **steeper near small errors**
- The controller reacts more aggressively to small deviations from the setpoint
- The surface retains the **same values at the four corners** as a linear fuzzy surface

This introduces a controlled form of nonlinearity, improving responsiveness without altering extreme operating behavior.

---

## ▶️ How to Run

1. Ensure that all required files are located in the same directory:
   - Simulink model (`.slx`)
   - Fuzzy inference system file (`.fis`)
   - MATLAB script (`.m`)

2. Open MATLAB and navigate to the project folder.

3. Run the main script.

---

##  Results

### 🔹 Reference Tracking

#### Initial (Ziegler–Nichols-based fuzzy PID)
- Aggressive response  
- Significant overshoot  
- Control signal saturation  

 Step Response:
![Initial Step Response](./results/ref_initial_response.png)

 Control Signal:
![Initial Control Signal](./results/ref_initial_control.png)

---

#### Final (Manually Tuned Fuzzy PID)
After manual tuning of scaling parameters:
- Reduced overshoot  
- Smoother response  
- Less time spent in saturation  

 Step Response:
![Tuned Step Response](./results/ref_tuned_response.png)

 Control Signal:
![Tuned Control Signal](./results/ref_tuned_control.png)

---

###  Disturbance Rejection

Using the same design approach, parameters were adapted for disturbance rejection:

- Improved attenuation of disturbances  
- Better utilization of control signal range  
- Stable and well-damped response  

 Step Response:
![Disturbance Response](./results/dist_response.png)

 Control Signal:
![Disturbance Control](./results/dist_control.png)

---

##  Tools & Technologies
- MATLAB / Simulink  
- Fuzzy Logic Toolbox  

---

##  Key Takeaways
- Ziegler–Nichols provides a **fast but aggressive baseline**  
- Fuzzification enables **nonlinear control behavior**  
- Manual tuning significantly improves:
  - Stability  
  - Overshoot  
  - Control effort  


---

##  Author
- Vasilije Nikčević  
- University of Belgrade, School of Electrical Engineering
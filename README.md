# Duffing Oscillator Lyapunov Spectrum Solver

![Fortran](https://img.shields.io/badge/Fortran-Modern-734f96?style=flat&logo=fortran)
![Python](https://img.shields.io/badge/Python-Analysis-3776AB?style=flat&logo=python)
![License](https://img.shields.io/badge/license-MIT-blue)

A high-performance numerical solver written in Modern Fortran to calculate the Lyapunov Exponent Spectrum of the forced, damped Duffing Oscillator. The project provides a modular Fortran implementation and includes a Jupyter Notebook for post-processing and visualizing chaotic dynamics.

## 🧮 Mathematical Context

The system is governed by the second-order non-linear differential equation:

$$
\ddot{x} + \alpha \dot{x} + \gamma x + \beta x^3 = \mu \sin(\omega t)
$$

The solver converts this into a system of first-order ODEs, which is then coupled with the **Variational Equations** to track the divergence of nearby trajectories:

$$
\dot{\Phi} = J(x) \Phi
$$

Where $J(x)$ is the Jacobian matrix. The solver utilizes the **Runge-Kutta 4th-order (RK4)** integration method and the **Gram-Schmidt Orthogonalization (GSO)** procedure to accurately compute the full Lyapunov spectrum, $\lambda_1$ and $\lambda_2$. 

## 🚀 Project Structure

| Directory | Content | Description |
| :--- | :--- | :--- |
| `src/` | `.f90` files | All core Fortran modules (`ode`, `integrator`, `lyapunov`, etc.). |
| `input/` | `.csv` files | Default simulation parameters (`parametros.csv`). |
| `notebooks/` | `.ipynb` files | Data analysis and visualization (e.g., Poincaré sections). |
| Root | `Makefile`, `README.md`, `LICENSE` | Build automation and documentation. |

## 🛠️ Compilation and Execution

### Prerequisites
* **Fortran Compiler:** `gfortran` (GNU Fortran) is required.
* **Build Tool:** GNU `make` (Highly Recommended).

### Method 1: Using `make` (Recommended)

The `Makefile` handles all dependencies and optimization flags automatically.

1.  **Build:**
    ```bash
    make
    ```
2.  **Run:**
    ```bash
    make run
    ```
    *(This command copies `input/parametros.csv` to the execution directory and runs the binary named `program`.)*

### Method 2: Manual Compilation (Advanced and Optimized)

These steps replicate the build process using the **highest optimization flags** (O3, Native Architecture, LTO). The order of compilation is crucial due to module dependencies.

1.  **Compile Modules to Objects (`.o`)**
    *(The `-J obj/` flag ensures module files `.mod` are placed in the `obj/` directory, and `-I obj/` ensures they are found.)*

    ```bash
    # 1. Compile all dependent modules
    gfortran -c -O3 -march=native -ffast-math -flto src/parameters.f90 src/ode.f90 src/integrator.f90 src/lyapunov.f90 src/init.f90 src/io.f90 -I obj/ -J obj/

    # 2. Compile the main program
    gfortran -c -O3 -march=native -ffast-math -flto src/main.f90 -I obj/ -J obj/
    ```

2.  **Link Executable:**
    ```bash
    gfortran -O3 -march=native -ffast-math -flto obj/*.o -o program
    ```
3.  **Execute (Requires `parametros.csv` in the current directory):**
    ```bash
    ./program
    ```

## 📊 Outputs

The solver generates the following files in the execution directory:

| Filename | Description |
| :--- | :--- |
| `RK4.DAT` | Full time-series trajectory $(t, x, \dot{x})$. |
| `LYAPUNOV.DAT` | Time evolution of the Lyapunov exponents $\lambda_1$ and $\lambda_2$. |
| `POINCARE.DAT` | Stroboscopic map points ($\dot{x}$ vs. $x$ at fixed phase).  |
| `PERIODIC.DAT` | Post-transient trajectory data. |
| `teste.csv` | Log of read input parameters. |

The results can be analyzed and plotted using the provided `notebooks/Analyser.ipynb` file.

## 📄 License

This project is licensed under the MIT License.
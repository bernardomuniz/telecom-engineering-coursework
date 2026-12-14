# Telecommunications Engineering: Coursework

![C](https://img.shields.io/badge/C-A8B9CC?logo=c&logoColor=black)
![Java](https://img.shields.io/badge/Java-ED8B00?logo=openjdk&logoColor=white)
![MATLAB](https://img.shields.io/badge/MATLAB-0076A8?logo=mathworks&logoColor=white)
![VHDL](https://img.shields.io/badge/VHDL-Quartus%20%7C%20ModelSim-6b4fbb)
![AVR](https://img.shields.io/badge/AVR-Assembly-555)
![Typst](https://img.shields.io/badge/Reports-Typst-239DAD?logo=typst&logoColor=white)

Assignments, labs and technical reports from my **Bachelor's in Telecommunications Engineering** at the **Federal Institute of Santa Catarina (IFSC), São José campus, Brazil**, organized by semester.

Each folder contains the source code and the report. Most reports are written in [Typst](https://typst.app) (`.typ` source + `.pdf`) and, like the course itself, are in Portuguese.


## Highlights

| Area | Work | Description |
|---|---|---|
| Signal processing | [**FIR & IIR filter design**](semester-5/PSD/finalproject) | Band-pass filters that isolate 750, 850 and 900 Hz tones sampled at 8 kHz. Seven designs per tone: FIR with Blackman, Hamming, Kaiser and rectangular windows, IIR Butterworth, Chebyshev and elliptic. The elliptic IIR met the specs with **order 6**, against 175+ for the best FIR window |
| Signal processing | [Fourier series & DTFT](semester-4/SIN) | Continuous- and discrete-time Fourier series, magnitude and phase spectra, DTFT and LTI systems, solved analytically and verified in MATLAB |
| Signal processing | [Sampling & DFT labs](semester-5/PSD) | Aliasing of sampled cosines and the DFT computed from its definition, checked against `fft()` |
| Networks | [**RIP vs. OSPF lab**](semester-5/RED/finalproject) | Three-router topology with a link failure under continuous ping: RIP took **≈2 min** to reconverge, OSPF rerouted with **no packet loss**. RIP updates and OSPF Hello, LS Update and LS Ack messages analyzed in Wireshark |
| Digital design | [**Traffic light controller**](semester-3/ELD2/finalproject2) | Two-way traffic light **FSM in VHDL** with a seconds counter, simulated in ModelSim and synthesized in Quartus for the DE2 FPGA board *(group work)* |
| Digital design | [Generic counters](semester-3/ELD2/homework3) | Parameterized 18-bit binary, Gray, Johnson, ring and **LFSR** counters with Fmax analysis |
| Digital design | [Seconds timer](semester-3/ELD2/finalproject1) | BCD counter, clock divider and 7-segment decoder on FPGA *(group work)* |
| Computer architecture | [AVR assembly](semester-4/AOC) | ATmega328P GPIO, external interrupts and timer/counter programmed in assembly; BIP processor exercises |
| Operating systems | [OS labs](semester-5/SOP) | Processes and `fork`, threads, race conditions (strict alternation, Peterson, TSL), semaphores, mutexes and monitors in C and Java, virtual memory analysis with `/proc`, `pmap` and `vmstat` |
| Software | [OOP projects](semester-3/POO) | Java projects with Gradle, including a Pac-Man-style game *(group work)* and [Battleship](https://github.com/bernardomuniz/java-battleship-game) |
| Integrator project | [Object recognition for a museum](semester-1/PJ1/finalproject) | Object recognition with artificial intelligence and a 3D model applied to a museum exhibit *(group work)* |

## Repository map

| Semester | Course | Folder | Main topics |
|:---:|---|---|---|
| 1 | Integrator Project I | [`PJ1`](semester-1/PJ1) | Engineering project, object recognition |
| 1 | Programming I | [`PRG1`](semester-1/PRG1) | C fundamentals: control flow, arrays, pointers, strings |
| 2 | Digital Electronics I | [`ELD1`](semester-2/ELD1) | Combinational logic in VHDL: mux/demux, Gray code, 7-segment display |
| 2 | Programming II | [`PRG2`](semester-2/PRG2) | Files, strings, structs, data structures in C |
| 3 | Digital Electronics II | [`ELD2`](semester-3/ELD2) | Sequential logic and FSMs in VHDL, timing (Fmax) |
| 3 | Object-Oriented Programming | [`POO`](semester-3/POO) | Java, UML, Gradle |
| 3 | Numerical Methods | [`CAN`](semester-3/CAN) | Numerical methods in MATLAB |
| 3 | Physics III | [`FSC3`](semester-3/FSC3) | Electric potential, Earth's magnetic field, optics (lab reports) |
| 3 | Solid Mechanics | [`MEC`](semester-3/MEC) | Shear force, bending moment, bending stress |
| 4 | Computer Architecture | [`AOC`](semester-4/AOC) | BIP processor, AVR assembly, interrupts, timers |
| 4 | Signals and Systems | [`SIN`](semester-4/SIN) | Signal transformations, LTI systems, Fourier series, DTFT |
| 5 | Digital Signal Processing | [`PSD`](semester-5/PSD) | Sampling, DFT/FFT, FIR and IIR filter design |
| 5 | Computer Networks | [`RED`](semester-5/RED) | Dynamic routing: RIP and OSPF |
| 5 | Operating Systems | [`SOP`](semester-5/SOP) | Processes, threads, synchronization, memory management |
| 5 | Transport Phenomena | [`FEN`](semester-5/FEN) | Heat transfer, hydrostatics, pump station sizing |

Later courses have their own repositories:

- [distributed-systems-labs](https://github.com/bernardomuniz/distributed-systems-labs): Docker, sockets, gRPC and REST
- [iot-ota-update-manager](https://github.com/bernardomuniz/iot-ota-update-manager): UDP multicast discovery and TCP firmware updates
- [smart-home-rest-api](https://github.com/bernardomuniz/smart-home-rest-api): Spring Boot REST APIs for home automation
- [esp32-s3-retro-handheld](https://github.com/bernardomuniz/esp32-s3-retro-handheld): handheld console built on the ESP32-S3 (Integrator Project II)

## Tools

C (GCC), Java (Gradle), MATLAB, VHDL (Intel Quartus Prime, ModelSim), AVR assembly, Wireshark, Linux, Typst.

## Running the code

- **C**: `gcc file.c -o program -lm && ./program`
- **Java (Gradle projects)**: `./gradlew run` inside the project folder
- **MATLAB**: open the `.m` file and run it
- **VHDL**: open the `.qar` archive in Quartus Prime; simulation scripts (`.do`) run in ModelSim

## Collaboration

Group projects list all members on the report cover. Teammates: Ygor Vinícius Martins, Germano Dolwitsch Coelho, Arthur Oliveira dos Reis, Igor da Silva, Tiago Cargnin Morandi and others.

---

Bernardo Muniz · Telecommunications Engineering student · IFSC São José, Brazil

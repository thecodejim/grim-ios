# Grim - iOS Remote for REAPER

Grim is a native iOS application designed to control the [Cockos REAPER](https://www.reaper.fm/) Digital Audio Workstation (DAW) over a local Wi-Fi network. Unlike generic web interfaces, Grim provides a native, responsive, and persistent control surface using Swift and UIKit.  

> **⚠️ ARCHIVED PROJECT (circa 2019)**
>
> This project was built over 6 years ago and is **no longer maintained**. It was developed using an older version of Swift and Xcode, and the REAPER web interface API may have changed significantly since then.
>
> This repository is provided for archival and educational purposes only. It is not guaranteed to compile or function on modern iOS versions or with current builds of REAPER without modification. Use at your own risk!


## Features

  * **Transport Control:** Real-time control of Play, Stop, Pause, Record, and Repeat status.
  * **Mixer Interface:**
      * View track metering (Peak/Position).
      * Control Volume and Pan.
      * Toggle Mute, Solo, Record Arm, Record Monitor, and FX status per track.
  * **Navigation:** View and jump to Markers and Regions defined in the project.
  * **Custom Actions Library:**
      * Create and persist custom Action buttons using REAPER Command IDs.
      * Stored locally using **Core Data**.
      * Supports toggle states for stateful actions (e.g., Metronome, Grid Lines).
  * **Demo Mode:** Includes a built-in offline demo service for testing UI and functionality without a live REAPER connection.

## Technical Architecture

Grim uses the **MVVM (Model-View-ViewModel)** architectural pattern to ensure separation of concerns and testability.

### Networking & Parsing

Grim interacts with REAPER's built-in Web Browser Interface (reaper\_www\_root).

  * **Protocol Oriented:** Networking is abstracted behind `ReaperNetwork`, `Session`, and `DataTask` protocols to facilitate mocking and unit testing.
  * **Custom Parsing:** REAPER's web interface returns data as tab-delimited strings (`\t`) rather than JSON. Grim implements a custom `ReaperModel` protocol to parse these raw strings into type-safe Swift structs (e.g., `ReaperTrack`, `ReaperTransport`).
  * **Connectivity:** Uses `NWPathMonitor` to handle Wi-Fi state changes automatically.

### Persistence

  * **Core Data:** Used to persist user-defined Custom Actions (`GrimAction`). This allows users to build a library of their most-used macros and command shortcuts that persists across app launches.

### Unit Testing

  * The project includes a dedicated test target (`grim-ios-tests`) covering:
      * Model parsing logic (Reaper string deserialization).
      * ViewModel logic.
      * Mock networking scenarios.

## Prerequisities & Setup

To control REAPER, the DAW must be configured to accept incoming HTTP requests.

1.  Open **REAPER** on your computer.
2.  Go to **Settings** -\> **Control/OSC/web**.
3.  Click **Add**.
4.  Choose **Web Browser Interface** from the Control Surface Mode dropdown.
5.  **Crucial:** In the "User Pages" setting, ensure you are using the standard `index.html` or basic API access. Grim expects the standard endpoints (`/_/TRANSPORT`, `/_/TRACK`, etc.).
6.  Note the **Access URL** (usually `http://192.168.x.x:8080`). You will need to enter this IP in the Grim app settings.

## Project Structure

```text
├── Core Logic
│   ├── SceneDelegate.swift       # Dep. Injection & App Start
│   └── CoreDataController.swift  # Database Manager
│
├── Networking (Protocol Oriented)
│   ├── NetworkController.swift   # Main Network Manager
│   ├── Protocols/                # Dependency Inversion
│   └── Resources/                # API Endpoint Definitions
│       ├── ReaperPlayResource    # Command: Play
│       └── ReaperUpdateResource  # Query: Get Full State
│
├── Data Models (Custom Parsing)
│   ├── Protocols/ReaperModel.swift  # Parsing Interface
│   ├── ReaperTrack.swift            # Track logic
│   └── ReaperTransport.swift        # Transport logic
│
└── UI & Presentation
    ├── View Model/               # State Management
    │   ├── MixerViewModel.swift
    │   └── TransportViewModel.swift
    └── View/                     # UIKit Components
        ├── MixerViewController.swift
        └── Custom Views
```

## Building the Project

1.  Clone the repository.
2.  Open `grim-ios.xcodeproj` in Xcode 13+.
3.  Ensure your signing team is selected in the Project Settings -\> Signing & Capabilities.
4.  Build and run on an iPhone Simulator or physical device.
      * *Note: To connect to a real instance of REAPER, the iOS device must be on the same Wi-Fi network as the host computer.*


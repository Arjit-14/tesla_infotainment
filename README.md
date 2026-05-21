Smart EV Dashboard is a Qt/QML-based automotive infotainment and navigation simulator inspired by modern electric vehicle interfaces. The project combines navigation, vehicle monitoring, multimedia playback, and climate control into a single interactive dashboard UI.

The application uses QtLocation and QtPositioning to simulate map-based navigation with animated vehicle movement and dynamically updated route information. Vehicle states such as battery percentage, charging, drive modes, traffic conditions, and tire pressure are managed through centralized state handling using QML singletons and timers.

Key Features:

* Interactive map navigation system
* Animated vehicle movement on routes
* Dynamic ETA, distance, and traffic simulation
* Eco / Comfort / Sport driving modes
* Battery drain and charging simulation
* Lock/unlock vehicle controls
* Tire pressure monitoring popup
* MP3 media player with playback controls
* Dual-zone temperature regulation
* Smooth UI animations and transitions

The project demonstrates Qt Quick UI design, state management, multimedia integration, and simulation logic for automotive dashboard systems.


1. Install Qt 6 with the following modules:

   * Qt Quick
   * Qt Location
   * Qt Positioning
   * Qt Multimedia

2. Open the project in Qt Creator.

3. Configure the correct Qt Kit (Desktop MinGW/MSVC).

4. Build the project.

5. Run the application.

Notes:

* The navigation system currently uses hardcoded coordinates and simulated route data.
* MP3 files and image assets must remain inside the project resource directory.
* OpenStreetMap (OSM) plugin is used for map rendering.

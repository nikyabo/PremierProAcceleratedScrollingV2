Premier Pro Accelerated Scrolling

Website, setup guide and a live demo of the acceleration: https://nvdreamspace.com/premiere-pro-scroll-amplifier

This AutoHotkey (AHK) script enhances Premiere Pro's timeline scrolling experience. While Premiere Pro lacks built-in options for adjusting scroll sensitivity, this script provides granular control, improving navigation precision.

AutoHotkey is open source. Here's the link to the repo if you want to study it:
https://github.com/AutoHotkey/AutoHotkey

Installation

1. Download the .exe file only.
2. Open it and make your adjustments, while testing them in Premiere Pro.
3. When you press (X) it minimizes to the system tray, allowing you to reopen it to change configurations

The reason AHK file is included in the upload so you can inspect what's inside the exe. You can compile the AHK code yourself and see it become the EXE file provided.

Features
Pixel Perfect Scrolling: Ensures precise, pixel-by-pixel navigation, ideal for timeline manipulation.
Standard Scrolling: Follows the default Windows scrolling behavior.
Scroll Interval: Adjusts the time between scroll packets, affecting smoothness. Lower values provide smoother scrolling, but values below 3ms might overload your system. (3ms is recommended)
Base Sensitivity: Controls the initial scroll speed of your mouse wheel. (1.0 represents the native Windows line-per-scroll)
Peak Sensitivity: Defines the acceleration of scrolling for rapid mouse wheel movements, allowing for faster navigation over long distances.
Apply to Normal Scrolling: By default, the script affects scrolling with the Alt key held down. Tick the checkbox to apply the configuration to regular scrolling as well.

How it Works
The script modifies Premiere Pro's timeline scrolling behavior, providing more control over scroll speed and precision. The presets and adjustable settings allow you to customize the scrolling experience to your preferences.

Note:
Pixel Perfect mode is highly recommended for precise timeline navigation in Premiere Pro.

Disclaimer
This script is provided as-is, and the author is not liable for any damages caused by its use.

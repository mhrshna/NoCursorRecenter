<p align="center">
  <img src="src/main/resources/assets/pausecursorfix/icon.png" width="128" height="128" alt="No Cursor Recenter">
</p>

<h1 align="center">No Cursor Recenter</h1>

<p align="center">Keeps your cursor in place when Minecraft releases the mouse.</p>

<p align="center">
  <a href="https://github.com/mhrshna/NoCursorRecenter/releases/latest">Download</a> ·
  <a href="https://github.com/mhrshna/NoCursorRecenter/issues">Report an issue</a> ·
  <a href="docs/README.ru.md">Русский</a>
</p>

<p align="center">
  <a href="https://www.curseforge.com/minecraft/mc-mods/no-cursor-recenter"><img alt="Download on CurseForge" src="https://img.shields.io/badge/CurseForge-Download-F16436?logo=curseforge&amp;logoColor=white"></a>
  <img alt="Minecraft 26.4" src="https://img.shields.io/badge/Minecraft-26.4-477a40">
  <img alt="Fabric" src="https://img.shields.io/badge/Loader-Fabric-c5b495">
  <img alt="Java 25" src="https://img.shields.io/badge/Java-25-785789">
</p>

## What it does

No Cursor Recenter prevents Minecraft from explicitly moving the pointer back to the center when it releases mouse input.

- **Switch apps comfortably.** Use the Windows key, Alt+Tab, or minimize the game without Minecraft requesting a cursor warp.
- **Normal pause behavior.** Pausing, menus, and gameplay keep their usual behavior.
- **Menus included.** The same fix applies when opening inventories and other screens.
- **Small and client-side.** No configuration and no Fabric API dependency.

## Install

1. Use Minecraft Java Edition **26.4**, **Java 25**, and **Fabric Loader 0.20.1 or later**.
2. Download the mod JAR from [Releases](https://github.com/mhrshna/NoCursorRecenter/releases/latest).
3. Put it in your Minecraft profile's `mods` folder, replacing any older copy, and restart the game.

Servers do not need this mod. [Mod Menu](https://github.com/TerraformersMC/ModMenu) is optional and displays the mod's name and icon.

## Compatibility

Cursor behavior can still depend on the operating system and SDL. Other mods that change mouse capture or pointer positioning may conflict. If SDL cannot release relative mouse mode, Minecraft's original implementation is allowed to run.

## Build from source

With **JDK 25** and **Gradle 9.8.0** installed:

```sh
gradle build
```

The JAR is written to `build/libs/`. On Windows, `./build-installed.ps1` can compile against a matching local Minecraft installation.

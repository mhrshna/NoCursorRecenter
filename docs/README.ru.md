<p align="center">

[Скачать на CurseForge](https://www.curseforge.com/minecraft/mc-mods/no-cursor-recenter)
  <img src="../src/main/resources/assets/pausecursorfix/icon.png" width="128" height="128" alt="No Cursor Recenter">
</p>

<h1 align="center">No Cursor Recenter</h1>

<p align="center">Курсор остаётся на месте, когда Minecraft освобождает мышь.</p>

<p align="center">
  <a href="https://github.com/mhrshna/NoCursorRecenter/releases/latest">Скачать</a> ·
  <a href="https://github.com/mhrshna/NoCursorRecenter/issues">Сообщить об ошибке</a> ·
  <a href="../README.md">English</a>
</p>

<p align="center">
  <img alt="Minecraft 26.4" src="https://img.shields.io/badge/Minecraft-26.4-477a40">
  <img alt="Fabric" src="https://img.shields.io/badge/Loader-Fabric-c5b495">
  <img alt="Java 25" src="https://img.shields.io/badge/Java-25-785789">
</p>

## Что делает мод

No Cursor Recenter убирает принудительное перемещение курсора в центр при освобождении мыши в Minecraft.

- **Удобное переключение.** Клавиша Windows, Alt+Tab и сворачивание игры без запроса Minecraft на перенос курсора.
- **Обычная пауза.** Пауза, меню и игровой процесс продолжают работать как обычно.
- **Поддержка меню.** Изменение действует также при открытии инвентаря и других экранов.
- **Только клиент.** Настройка и Fabric API не требуются.

## Установка

1. Нужны **Minecraft Java 26.4**, **Java 25** и **Fabric Loader 0.20.1 или новее**.
2. Скачай основной JAR из [Releases](https://github.com/mhrshna/NoCursorRecenter/releases/latest).
3. Помести его в папку `mods` своего профиля Minecraft, замени старую версию и перезапусти игру.

На сервер устанавливать мод не нужно. [Mod Menu](https://github.com/TerraformersMC/ModMenu) необязателен: в нём отображаются название и иконка.

## Совместимость

Поведение курсора зависит также от ОС и SDL. Возможны конфликты с другими модами управления мышью. Если SDL не смог отключить относительный режим, выполняется исходная реализация Minecraft.

## Сборка

С установленными **JDK 25** и **Gradle 9.8.0** выполни `gradle build`. Результат появится в `build/libs/`.

В Windows можно использовать `./build-installed.ps1` с подходящей установленной версией Minecraft.

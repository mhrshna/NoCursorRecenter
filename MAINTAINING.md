# Сборка и выпуск No Cursor Recenter

## Структура

- `InputConstantsMixin.java` — вся логика: перехватывает `InputConstants.releaseMouse(Window, double, double)`, отключает относительный режим SDL и показывает курсор без явного перемещения. Если отключение режима не удалось, выполняется ванильная реализация.
- `fabric.mod.json` — отображаемое название, окружение и зависимости.
- `pausecursorfix.mixins.json` — регистрация Mixin; defaultRequire: 1 помогает обнаружить исчезнувшую точку внедрения при запуске.
- `gradle.properties` — версии Minecraft, Loader и мода, имя JAR.
- `build.gradle` — Loom, Java 25, подстановка версий.

Внутренний ID pausecursorfix и Java-пакет сохранены для совместимости с существующими установками. Пользовательское название — No Cursor Recenter. Автор — mhrshna. Ссылки на исходники и Issues указаны в fabric.mod.json.

## Сборка

Нужны JDK 25 и Gradle 9.8.0. Команда из корня: `gradle build`.
Проект пока не содержит Gradle Wrapper.

В Windows можно собрать мод командой `./build-installed.ps1`, используя подходящую локальную установку Minecraft.

Основной JAR появится в `build/libs/`. Файл -sources.jar в игру не устанавливают.

В дальнейшем для воспроизводимой локальной сборки выполните `gradle wrapper --gradle-version 9.8.0`, добавьте скрипты и gradle/wrapper в Git. Затем используйте `./gradlew build` на Linux или macOS и `./gradlew.bat build` в Windows.

## Обновление Minecraft

1. Создайте ветку для новой версии игры.
2. В gradle.properties измените minecraft_version. Проверьте подходящий loader_version на https://fabricmc.net/develop/ и увеличьте mod_version при изменении мода. Суффикс +версия-игры добавляется автоматически.
3. Соберите проект. Версии Minecraft и Loader в fabric.mod.json подставляются автоматически. При необходимости обновите Loom в build.gradle и локальную версию Gradle. Если меняется Java, согласуйте build.gradle, build-installed.ps1, fabric.mod.json и mixin-конфигурацию.
4. Проверьте исходник InputConstants.releaseMouse в новой игре: сигнатуру, SDL API и новые обязательные действия. Mixin заменяет всё тело метода, поэтому успешной компиляции недостаточно.
5. Запустите игру и пройдите проверки ниже. Обновите требования в README.
6. Загрузите новый JAR в существующий проект Modrinth, указав точную проверенную версию Minecraft.

Если метод и SDL API не менялись, обычно достаточно обновить версии, собрать и проверить в игре. Полностью автоматическое подтверждение совместимости невозможно. Для старых версий с другим вводом мыши может понадобиться отдельный Mixin; для Minecraft до 26.1 отличается также схема Loom/mappings.

Текущая зависимость Minecraft строгая. Если один JAR должен поддерживать несколько версий, проверьте каждую и измените также ограничение в fabric.mod.json: одного списка на Modrinth недостаточно.

## Проверка выпуска

- Windows key, Alt+Tab, сворачивание и возврат в игру, несколько повторов.
- Esc: пауза и меню работают как обычно.
- Инвентарь, сундук и настройки: курсор виден, кнопки нажимаются.
- Возврат в игру: захват мыши и управление камерой работают.
- Оконный и полноэкранный режимы; сначала без других модов управления курсором.
- Не заявляйте проверку других ОС, если её не проводили. Компиляция не заменяет проверку поведения.

## Modrinth

Название: No Cursor Recenter.
Краткое описание: Prevents cursor recentering when switching away from Minecraft or opening menus.
Основное описание — README без раздела Development.
Загрузчик — Fabric; окружение — только клиент.
Fabric API не требуется.

Загружайте основной JAR, указывайте проверенные версии игры и краткий changelog. Не создавайте отдельный проект для каждой версии Minecraft. Проверьте автоматически определённые метаданные после загрузки.

Источники:
- https://docs.fabricmc.net/develop/loom/
- https://fabricmc.net/develop/
- https://modrinth.com/news/article/streamlined-version-creation/

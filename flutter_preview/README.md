# Vibic для Android · Flutter

Первый этап переноса мобильных экранов из ветки `dark-theme`. В приложении доступны список чатов, поиск, фильтры «Все», «Личные» и «Сообщества» и экран переписки. Пробные сообщения появляются в истории и обновляют строку чата до перезапуска приложения.

[Макеты Figma](https://www.figma.com/design/uD312M8lJDp2csaNe4U1aU/vibic?node-id=276-3)

## Запуск на Android

Понадобятся Flutter 3.50+, JDK 17 и Android SDK. Откройте каталог `flutter_preview` как Flutter-проект в Android Studio. Запустите Android-эмулятор или подключите телефон с включённой отладкой по USB.

```sh
flutter pub get
flutter devices
flutter run -d <device-id>
```

Команда `flutter build apk --debug` собирает файл `build/app/outputs/flutter-apk/app-debug.apk` для установки на Android. Приложение устанавливается с именем **Vibic Preview** и отдельным идентификатором `com.vibic.vibic_flutter_preview`.

## Код

- `lib/main.dart` запускает Flutter-приложение.
- `lib/chats.dart` содержит список чатов и фильтры.
- `lib/conversation.dart` содержит переписку и поле ввода.
- `android/` содержит Gradle-конфигурацию и точку входа Android.

Для ревью используются локальные примеры. Авторизация, соединение с сервером, вложения и аудио потребуют отдельного этапа. В Kotlin за список и переписку отвечают `MainFragment` и `ChatDetailActivity`.

```sh
flutter analyze
flutter test
```

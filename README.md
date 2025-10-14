# **RickAndMorty_update**

**RickAndMorty_update** — небольшое Flutter-приложение, показывающее персонажей вселенной **«Rick and Morty»** через публичный GraphQL API.  

**Особенности проекта:**
- Работа с **GraphQL** через `graphql_flutter`  
- Управление состоянием с помощью **flutter_riverpod**  
- Кеширование изображений через **cached_network_image**  
- Локальное хранилище персонажей с помощью **hive**  

Исходники доступны в репозитории: [GitHub](https://github.com/Muhammad-true/RickAndMorty_update)

### Архитектура и ключевые технологии
- `GraphQL` через `graphql_flutter` (endpoint: https://rickandmortyapi.com/graphql)
- Управление состоянием: `flutter_riverpod`
- Кеширование изображений: `cached_network_image`
- Локальное хранилище: `hive` (+ `hive_flutter`)

---

## Требования (версии инструментов)
- Flutter: >= 3.29.0 (stable), ревизия канала: ea121f8859e4b13e47a8f845e4586164519588bc
- Dart SDK: >= 3.7.2 < 4.0.0

Проверить локальные версии:

```bash
flutter --version
dart --version
```

## Основные зависимости
- graphql_flutter: ^5.2.1
- flutter_riverpod: ^3.0.2
- cached_network_image: ^3.4.1
- hive: ^2.2.3
- hive_flutter: ^1.1.0
- path_provider: ^2.1.5
- cupertino_icons: ^1.0.8

Dev-зависимости:
- build_runner: ^2.5.4
- hive_generator: ^2.0.1
- flutter_lints: ^5.0.0
- flutter_test: sdk: flutter

Полный список и точные зафиксированные версии смотрите в `pubspec.yaml` и `pubspec.lock`.

---

## Установка и запуск

1) Клонируйте проект
```bash
git clone https://github.com/Muhammad-true/RickAndMorty_update.git
cd RickAndMorty_update
```

2) Установите зависимости
```bash
flutter pub get
```

3) (Опционально, используются типы/адаптеры Hive, требующие генерации)
```bash
dart run build_runner build --delete-conflicting-outputs
```

4) Запустите приложение на подключенном устройстве/эмуляторе
```bash
flutter run
```

### Web
```bash
flutter run -d chrome
```

### Сборка релизов
- Android (APK):
```bash
flutter build apk --release
```

- iOS:
```bash
flutter build ios --release
```

- Web:
```bash
flutter build web --release
```

---

## Конфигурация
Проект не требует секретных ключей или `.env`. GraphQL endpoint задан по умолчанию в `lib/src/core/graphql/graphql_client.dart` и указывает на публичный API `https://rickandmortyapi.com/graphql`.

---
## Установка APK (Android)

Если вы хотите сразу установить приложение на устройство Android без сборки из исходников:

1. Скачайте APK-файл из папки https://github.com/Muhammad-true/RickAndMorty_update/tree/main/release_apk.

2. Разрешите установку приложений из неизвестных источников на вашем устройстве Android (Settings → Security → Install unknown apps).

3. Установите APK, кликнув по файлу.

4. Запустите приложение и наслаждайтесь просмотром персонажей вселенной «Rick and Morty».


## Полезные ссылки
- Документация Flutter: https://docs.flutter.dev
- Репозиторий проекта: https://github.com/Muhammad-true/RickAndMorty_update



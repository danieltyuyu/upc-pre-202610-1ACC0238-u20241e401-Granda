# Documentación Técnica del Proyecto `superhero`

Documentación completa de la arquitectura, estructura, estilo de implementación, clases, funciones y conexiones del proyecto Flutter `superhero` (`pe.edu.upc.superhero`).

---

## 1. Visión General, Versiones y Configuración

- **Nombre del paquete:** `superhero`
- **Application ID / Namespace (Android):** `pe.edu.upc.superhero`
- **Versión de la app:** `1.0.0+1`

### Versiones de SDK, Entorno y Build

| Componente | Versión / Restricción | Fuente |
| :--- | :--- | :--- |
| **Flutter SDK** | `>=3.44.0` (canal `stable`, rev. `abaf9c523780a608bd46686fd5e53740a07077f8`) | `pubspec.lock` / `.metadata` |
| **Dart SDK** | `^3.13.5` (`>=3.13.5 <4.0.0`) | `pubspec.yaml` / `pubspec.lock` |
| **Gradle Wrapper** | `9.3.1` (`gradle-9.3.1-all.zip`) | `android/gradle/wrapper/gradle-wrapper.properties` |
| **Android Gradle Plugin (AGP)** | `9.1.0` (`com.android.application`) | `android/settings.gradle.kts` |
| **Kotlin** | `2.4.0` (`org.jetbrains.kotlin.android`) | `android/settings.gradle.kts` |
| **Java / JVM Target** | `17` (`JavaVersion.VERSION_17` / `JvmTarget.JVM_17`) | `android/app/build.gradle.kts` |
| **Flutter Plugin Loader** | `1.0.0` (`dev.flutter.flutter-plugin-loader`) | `android/settings.gradle.kts` |

### Dependencias (`pubspec.yaml` y `pubspec.lock`)

| Paquete | Restricción (`pubspec.yaml`) | Versión Exacta (`pubspec.lock`) | Propósito |
| :--- | :--- | :--- | :--- |
| `flutter` | SDK | SDK (`0.0.0`) | Framework UI |
| `http` | `^1.6.0` | `1.6.0` | Consumo de API REST (`HeroApi`) |
| `get_it` | `^9.3.0` | `9.3.0` | Contenedor de inyección de dependencias / Service Locator |
| `sqflite` | `^2.4.6` | `2.4.6` | Base de datos local SQLite (`AppDatabase`, `HeroDao`) |
| `path` | `^1.9.1` | `1.9.1` | Construcción segura de rutas de archivos (`join` para `superhero.db`) |
| `cupertino_icons` | `^1.0.8` | `1.0.9` | Iconografía estilo iOS |
| `flutter_lints` *(dev)* | `^6.0.0` | `6.0.0` | Reglas de análisis estático en `analysis_options.yaml` |

> **Dependencias transitivas clave de `sqflite` (`pubspec.lock`):** `sqflite_android` (`2.4.6`), `sqflite_darwin` (`2.4.6`), `sqflite_common` (`2.5.17`), `sqflite_platform_interface` (`2.4.4`).

---

## 2. Estructura de Carpetas y Arquitectura

El proyecto sigue una arquitectura **Feature-First** combinada con **Clean Architecture** (capas `domain`, `application`, `infrastructure`, `presentation`) y **MVVM** en la capa de presentación.

```text
lib/
├── main.dart                                       # Punto de entrada y widget raíz MyApp
├── core/
│   └── service_locator.dart                        # Registro de dependencias con GetIt
└── features/
    └── home/
        ├── application/
        │   └── get_heroes_use_case.dart            # Caso de uso: buscar/obtener héroes
        ├── domain/
        │   ├── hero.dart                           # Entidad de dominio Hero
        │   ├── hero_repository.dart                # Contrato (interfaz) del repositorio
        │   └── power_stats.dart                    # Objeto de valor PowerStats
        ├── infrastructure/
        │   ├── hero_repository_impl.dart           # Implementación de HeroRepository + mapeo DTO -> Domain
        │   ├── local/
        │   │   ├── app_database.dart               # Inicialización y esquema SQLite (superhero.db)
        │   │   ├── hero_dao.dart                   # DAO para operaciones CRUD en tabla heroes
        │   │   └── hero_entity.dart                # Entidad de base de datos local (toMap / fromMap)
        │   └── remote/
        │       ├── hero_api.dart                   # Cliente HTTP hacia superheroapi.com
        │       ├── hero_dto.dart                   # DTO principal de respuesta JSON
        │       ├── image_dto.dart                  # DTO para imagen del héroe
        │       └── power_stats_dto.dart            # DTO para estadísticas de poder
        └── presentation/
            ├── hero_card.dart                      # Tarjeta visual de un héroe
            ├── home_page.dart                      # Pantalla principal de búsqueda y listado
            └── home_view_model.dart                # ViewModel con ChangeNotifier
```

---

## 3. Cómo Programa y Estructura el Proyecto el Profesor (Patrones y Convenciones)

1. **Sintaxis moderna de Dart 3 (`const new` / `new`):**
   El profesor utiliza la sintaxis de constructor primario/anónimo con `new` y *initializing formals* privados:
   - `const new({required this._repository});` en `GetHeroesUseCase`
   - `const new({required this._api});` en `HeroRepositoryImpl`
   - `const new({required this._appDatabase});` en `HeroDao`
   - `const new({super.key, required this._viewModel});` en `HomePage`
   - `new({required this._getHeroes});` en `HomeViewModel`
   - `const new({...});` en `Hero`, `PowerStats`, `HeroDto`, `ImageDto`, `PowerStatsDto`, `HeroEntity`, `HeroCard`.

2. **Resolución de colisión de nombres con `Hero` de Flutter:**
   Flutter tiene un widget nativo llamado `Hero` en `package:flutter/material.dart`. Para evitar ambigüedad en la capa de presentación, el profesor importa el modelo de dominio con un alias:
   ```dart
   import 'package:superhero/features/home/domain/hero.dart' as hero;
   ```
   Y lo referencia como `hero.Hero` en `HomeViewModel`, `HomePage` y `HeroCard`.

3. **Inyección de dependencias con `GetIt` (`core/service_locator.dart`):**
   - Usa `registerLazySingleton` para servicios sin estado de pantalla (`HeroApi`, `HeroRepository`, `GetHeroesUseCase`).
   - Usa `registerFactory` para el `HomeViewModel`, de modo que cada pantalla obtenga su propia instancia fresca.
   - Se inicializa antes de `runApp` llamando a `setupDependencies()` en `main()`.

4. **Gestión de estado nativa (sin `Provider` ni `Bloc`):**
   - `HomeViewModel` extiende `ChangeNotifier` y expone *getters* públicos para leer campos privados (`_heroes`, `_isLoading`, `_errorMessage`).
   - `HomePage` es un `StatelessWidget` que recibe el `HomeViewModel` por constructor y escucha cambios usando `ListenableBuilder`.

5. **Separación estricta de modelos por capa:**
   - **Remoto (`HeroDto`, `PowerStatsDto`, `ImageDto`):** Parsean el JSON crudo (`fromJson`).
   - **Dominio (`Hero`, `PowerStats`):** Modelos limpios independientes de JSON o SQLite. La conversión se hace en `HeroRepositoryImpl`.
   - **Local (`HeroEntity`):** Modelo plano adaptado a columnas SQLite (`toMap`, `fromMap`).

6. **Tolerancia a datos de la API externa:**
   En `HeroDto.fromJson` y `PowerStatsDto.fromJson`, los campos numéricos llegan como `String` (y en `superheroapi.com` a veces llegan como `"null"`), por lo que el profesor usa `int.tryParse(json['...']) ?? 0`.

7. **Validación HTTP con `dart:io`:**
   En `HeroApi.searchHeroes` verifica `response.statusCode == HttpStatus.ok` (200) antes de decodificar el JSON.

---

## 4. Diagrama de Conexiones y Flujo de Datos

### Flujo activo (UI -> API -> UI)

```mermaid
flowchart TD
    Main["main()"] -->|"1. setupDependencies()"| GetIt["GetIt (service_locator.dart)"]
    Main -->|"2. runApp(MyApp)"| MyApp["MyApp"]
    MyApp -->|"getIt&lt;HomeViewModel&gt;()"| HomePage["HomePage (StatelessWidget + ListenableBuilder)"]

    HomePage -->|"onSubmitted(query)"| VM["HomeViewModel (ChangeNotifier)"]
    VM -->|"execute(query)"| UC["GetHeroesUseCase"]
    UC -->|"getHeroes(query)"| RepoIface["HeroRepository (abstract)"]
    RepoIface -.->|"implementado por"| RepoImpl["HeroRepositoryImpl"]
    RepoImpl -->|"searchHeroes(query)"| API["HeroApi (http.get)"]
    API -->|"JSON -> HeroDto"| RepoImpl
    RepoImpl -->|"mapea DTO -> hero.Hero"| UC
    UC -->|"List&lt;hero.Hero&gt;"| VM
    VM -->|"notifyListeners()"| HomePage
    HomePage -->|"ListView.builder"| Card["HeroCard"]
```

### Grafo de dependencias registradas en `GetIt`

```text
HomeViewModel (Factory)
 └── GetHeroesUseCase (LazySingleton)
      └── HeroRepository -> HeroRepositoryImpl (LazySingleton)
           └── HeroApi (LazySingleton)
```

### Capa local SQLite (implementada, pendiente de conexión)

```text
AppDatabase (superhero.db, tabla: heroes)
 └── HeroDao (insertHero, deleteHero, getAllHeroes)
      └── HeroEntity (toMap / fromMap)
```
> **Nota:** `AppDatabase` y `HeroDao` están implementados en `infrastructure/local/`, pero actualmente **no están registrados** en `service_locator.dart` ni inyectados en `HeroRepositoryImpl`.

---

## 5. Documentación Detallada por Archivo, Clase y Función

### 5.1 Arranque e Inyección de Dependencias

#### `lib/main.dart`
- **`void main()`**: Llama a `setupDependencies()` para registrar todas las dependencias en `GetIt` y luego ejecuta `runApp(const MyApp())`.
- **`MyApp` (`StatelessWidget`)**:
  - Construye un `MaterialApp` con `debugShowCheckedModeBanner: false`.
  - Define como `home` a `HomePage(viewModel: getIt<HomeViewModel>())`.

#### `lib/core/service_locator.dart`
- **`final getIt = GetIt.instance;`**: Instancia global del contenedor.
- **`void setupDependencies()`**:
  1. Registra `HeroApi` como `LazySingleton`.
  2. Registra `HeroRepository` con implementación `HeroRepositoryImpl(api: getIt<HeroApi>())` como `LazySingleton`.
  3. Registra `GetHeroesUseCase(repository: getIt<HeroRepository>())` como `LazySingleton`.
  4. Registra `HomeViewModel(getHeroes: getIt<GetHeroesUseCase>())` como `Factory`.

---

### 5.2 Capa de Dominio (`lib/features/home/domain/`)

#### `lib/features/home/domain/hero.dart`
- **Clase `Hero`**:
  - Campos (`final`): `int id`, `String name`, `PowerStats powerStats`, `String image`.
  - Constructor: `const new({required this.id, required this.name, required this.powerStats, required this.image})`.

#### `lib/features/home/domain/power_stats.dart`
- **Clase `PowerStats`**:
  - Campos (`final int`): `intelligence`, `strength`, `speed`, `durability`, `power`, `combat`.
  - Constructor: `const new({required this.intelligence, required this.strength, required this.speed, required this.durability, required this.power, required this.combat})`.

#### `lib/features/home/domain/hero_repository.dart`
- **Clase abstracta `HeroRepository`**:
  - `Future<List<Hero>> getHeroes(String query);`: Contrato que define la búsqueda de héroes por texto.

---

### 5.3 Capa de Aplicación (`lib/features/home/application/`)

#### `lib/features/home/application/get_heroes_use_case.dart`
- **Clase `GetHeroesUseCase`**:
  - Dependencia privada: `final HeroRepository _repository`.
  - Constructor: `const new({required this._repository})`.
  - **`Future<List<Hero>> execute(String query) async`**: Delega la obtención de héroes a `_repository.getHeroes(query)`.

---

### 5.4 Capa de Infraestructura — Remota (`lib/features/home/infrastructure/remote/`)

#### `lib/features/home/infrastructure/remote/hero_api.dart`
- **Clase `HeroApi`**:
  - `final String baseUrl`: `'https://www.superheroapi.com/api.php/f274286a22873ec9fc7a5782940f7ca2/search'`
  - **`Future<List<HeroDto>> searchHeroes(String query) async`**:
    - Construye la URL `$baseUrl/$query` con `Uri.parse`.
    - Realiza petición `http.get(url)`.
    - Si `response.statusCode == HttpStatus.ok` (200), decodifica el cuerpo con `jsonDecode(response.body)`, extrae la lista `jsonResponse['results']` y la transforma a `List<HeroDto>` usando `HeroDto.fromJson`.
    - Si el código HTTP no es 200, lanza `Exception('Failed to load heroes')`.

#### `lib/features/home/infrastructure/remote/hero_dto.dart`
- **Clase `HeroDto`**:
  - Campos: `int id`, `String name`, `PowerStatsDto powerStats`, `ImageDto image`.
  - **`factory HeroDto.fromJson(Map<String, dynamic> json)`**:
    - Parsea `id` con `int.tryParse(json['id']) ?? 0`.
    - Lee `name` como `String`.
    - Construye `powerStats` con `PowerStatsDto.fromJson(json['powerstats'])`.
    - Construye `image` con `ImageDto.fromJson(json['image'])`.

#### `lib/features/home/infrastructure/remote/power_stats_dto.dart`
- **Clase `PowerStatsDto`**:
  - Campos (`int`): `intelligence`, `strength`, `speed`, `durability`, `power`, `combat`.
  - **`factory PowerStatsDto.fromJson(Map<String, dynamic> json)`**:
    - Convierte cada estadística de `String` a `int` usando `int.tryParse(...) ?? 0`.

#### `lib/features/home/infrastructure/remote/image_dto.dart`
- **Clase `ImageDto`**:
  - Campo: `String url`.
  - **`factory ImageDto.fromJson(Map<String, dynamic> json)`**: Extrae `json['url'] as String`.

---

### 5.5 Capa de Infraestructura — Repositorio (`lib/features/home/infrastructure/`)

#### `lib/features/home/infrastructure/hero_repository_impl.dart`
- **Clase `HeroRepositoryImpl implements HeroRepository`**:
  - Dependencia privada: `final HeroApi _api`.
  - Constructor: `const new({required this._api})`.
  - **`Future<List<Hero>> getHeroes(String query) async`**:
    - Llama a `_api.searchHeroes(query)` obteniendo `List<HeroDto>`.
    - Mapea cada `HeroDto` a una entidad de dominio `Hero` (incluyendo la conversión de `PowerStatsDto` a `PowerStats` y `dto.image.url` a `String image`).

---

### 5.6 Capa de Infraestructura — Local (`lib/features/home/infrastructure/local/`)

#### `lib/features/home/infrastructure/local/app_database.dart`
- **Clase `AppDatabase`**:
  - Campo privado: `Database? _database`.
  - **`Future<Database> get database async`**: Retorna `_database` si ya fue inicializada; de lo contrario llama a `_initDatabase()`.
  - **`Future<Database> _initDatabase() async`**:
    - Abre/crea la base de datos `superhero.db` en `getDatabasesPath()` con `version: 1`.
    - En `onCreate` ejecuta el SQL de creación de la tabla `heroes`:
      ```sql
      CREATE TABLE heroes (
        id INTEGER PRIMARY KEY,
        name TEXT,
        image TEXT,
        intelligence INTEGER,
        strength INTEGER,
        speed INTEGER,
        durability INTEGER,
        power INTEGER,
        combat INTEGER
      )
      ```

#### `lib/features/home/infrastructure/local/hero_entity.dart`
- **Clase `HeroEntity`**:
  - Campos (`final`): `int id`, `String name`, `String image`, `int intelligence`, `int strength`, `int speed`, `int durability`, `int power`, `int combat`.
  - **`Map<String, dynamic> toMap()`**: Serializa la entidad a un mapa clave-valor para SQLite.
  - **`factory HeroEntity.fromMap(Map<String, dynamic> map)`**: Reconstruye `HeroEntity` desde una fila de SQLite.

#### `lib/features/home/infrastructure/local/hero_dao.dart`
- **Clase `HeroDao`**:
  - Dependencia privada: `final AppDatabase _appDatabase`.
  - Constructor: `const new({required this._appDatabase})`.
  - **`Future<void> insertHero(HeroEntity hero) async`**: Inserta un registro en la tabla `'heroes'` usando `ConflictAlgorithm.replace` (upsert).
  - **`Future<void> deleteHero(int id) async`**: Elimina de `'heroes'` donde `id = ?`.
  - **`Future<List<HeroEntity>> getAllHeroes() async`**: Consulta todos los registros de `'heroes'` (`db.query('heroes')`) y los mapea con `HeroEntity.fromMap`.

---

### 5.7 Capa de Presentación (`lib/features/home/presentation/`)

#### `lib/features/home/presentation/home_view_model.dart`
- **Clase `HomeViewModel extends ChangeNotifier`**:
  - Dependencia privada: `final GetHeroesUseCase _getHeroes`.
  - Estado privado + *getters* públicos:
    - `List<hero.Hero> _heroes = []` (`get heroes`)
    - `bool _isLoading = false` (`get isLoading`)
    - `String? _errorMessage` (`get errorMessage`)
  - **`Future<void> searchHeroes(String query) async`**:
    1. Pone `_isLoading = true` y llama a `notifyListeners()`.
    2. En `try`: asigna `_heroes = await _getHeroes.execute(query)`.
    3. En `catch (e)`: guarda `_errorMessage = e.toString()`.
    4. En `finally`: pone `_isLoading = false` y llama a `notifyListeners()`.

#### `lib/features/home/presentation/home_page.dart`
- **Clase `HomePage extends StatelessWidget`**:
  - Recibe `final HomeViewModel _viewModel`.
  - En `build`, envuelve un `Scaffold` + `SafeArea` dentro de un `ListenableBuilder(listenable: _viewModel, ...)`.
  - Estructura visual (`Column`):
    1. `Padding` con un `TextField` (`OutlineInputBorder`), que dispara `_viewModel.searchHeroes(query)` en `onSubmitted`.
    2. Renderizado condicional del cuerpo (`Expanded`):
       - Si `isLoading`: `Center(child: CircularProgressIndicator())`.
       - Else if `errorMessage != null`: `Center(child: Text(errorMessage))`.
       - Else: `ListView.builder` que renderiza un `HeroCard(item: heroes[index])` por cada elemento.

#### `lib/features/home/presentation/hero_card.dart`
- **Clase `HeroCard extends StatelessWidget`**:
  - Recibe `final hero.Hero item`.
  - Renderiza un `Card` dentro de `Padding(left: 8, right: 8)` con un `Row`:
    - `Image.network(item.image, width: 96, height: 96, fit: BoxFit.cover)` con `errorBuilder` que muestra un `SizedBox(96x96)` con `Icon(Icons.error_outline)` si falla la carga de imagen.
    - `Text(item.name, style: TextStyle(fontWeight: FontWeight.bold))`.

---

## 6. Observaciones Técnicas del Estado Actual

1. **Persistencia local lista pero desconectada:** `AppDatabase`, `HeroEntity` y `HeroDao` están completos, pero aún no se registran en `service_locator.dart` ni se consumen desde `HeroRepositoryImpl` o un nuevo caso de uso (ej. favoritos).
2. **Limpieza de `_errorMessage`:** En `HomeViewModel.searchHeroes`, si una búsqueda falla y luego se realiza otra exitosa, `_errorMessage` no se reinicia a `null` antes del `try`, por lo que la UI seguiría mostrando el error anterior.
3. **Permiso de Internet en Android:** `android/app/src/main/AndroidManifest.xml` no declara explícitamente `<uses-permission android:name="android.permission.INTERNET"/>`, necesario para compilaciones `release` en Android.
4. **Tests (`test/widget_test.dart`):** Conserva el test autogenerado del contador de Flutter (`Counter increments smoke test`), por lo que no valida `HomePage`.


---

## 7. Implementación Aplicada: Caso `BookVerseApp` (`pe.edu.upc.book_verse_app`)

Tomando como base exacta la arquitectura de `superhero` (Feature-First + Clean Architecture + MVVM con `GetIt`, `ChangeNotifier` y `ListenableBuilder`), se implementó el caso **BookVerseApp** (Crisol):

### Diferencias y mejoras respecto a la plantilla base
1. **Persistencia local SQLite conectada de extremo a extremo:**
   - `AppDatabase` (`bookverse.db`, tabla `books`), `BookEntity` y `BookDao` están registrados en `service_locator.dart` e inyectados en `BookRepositoryImpl` junto con `BookApi`.
   - Casos de uso dedicados: `SearchBooksUseCase`, `GetFavoriteBooksUseCase`, `SaveFavoriteBookUseCase` y `DeleteFavoriteBookUseCase`.
2. **Limpieza de `_errorMessage` en ViewModels:**
   - Tanto `ShowBooksViewModel` como `FavoriteBooksViewModel` reinician `_errorMessage = null` al iniciar una operación, evitando que errores previos permanezcan en pantalla tras una consulta exitosa.
3. **Configuración Android completa:**
   - `minSdk = 24` y `JavaVersion.VERSION_17` en `android/app/build.gradle.kts`.
   - Permiso `<uses-permission android:name="android.permission.INTERNET"/>` y etiqueta `BookVerseApp` en `android/app/src/main/AndroidManifest.xml`.
   - Ícono distintivo generado en `assets/icon/app_icon.png` y exportado a `mipmap-mdpi`..`xxxhdpi/ic_launcher.png`, además de imagen de branding en `assets/images/branding.png`.
4. **Pruebas automatizadas (`test/widget_test.dart`):**
   - 3 pruebas de widget con repositorio falso (`_FakeBookRepository`) validando `HomePage`, búsqueda + modal de confirmación en `ShowBooksPage`, y listado sin `ListTile` + modal de eliminación en `FavoriteBooksPage`.

---

## 8. Errores Encontrados Durante la Ejecución y Cómo se Solucionaron

| # | Error / Síntoma | Causa Raíz | Solución Aplicada |
| :-: | :--- | :--- | :--- |
| 1 | `Got TLS error trying to find package ... at https://pub.dev` | Fallo de verificación TLS al consultar `pub.dev` desde la red/entorno actual. | Ejecutar `flutter pub get --offline` usando los paquetes cacheados en `%LOCALAPPDATA%\Pub\Cache`. |
| 2 | `Because book_verse_app depends on sqflite any which requires SDK version ^3.12.0, version solving failed` | El `flutter` en el `PATH` del sistema era `3.29.0` (Dart `3.7.0`), mientras que `sqflite 2.4.5` requiere Dart `^3.12.0`. | Usar el SDK instalado en `C:\dev\flutter-3.47.7\bin\flutter.bat` (Flutter `3.47.7` / Dart `3.13.5`). |
| 3 | `Your project's Android Gradle Plugin version (8.7.0) is lower than Flutter's minimum supported version (8.11.1)` | `flutter create` inicial corrió con la versión antigua y dejó AGP `8.7.0` y Kotlin `1.8.22`. | Actualizar `android/settings.gradle.kts` a `com.android.application` `9.1.0` y `org.jetbrains.kotlin.android` `2.4.0`. |
| 4 | `'var jvmTarget: String' is deprecated. Please migrate to the compilerOptions DSL` (3 errores en `build.gradle.kts`) | En Kotlin `2.4.0` + AGP `9.1.0`, el bloque `kotlinOptions { jvmTarget = ... }` dentro de `android {}` deja de compilar. | Remover `kotlinOptions` de `android {}` y agregar al final de `android/app/build.gradle.kts`: `kotlin { compilerOptions { jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17) } }`. |
| 5 | `WebSocketException: Connection to 'http://127.0.0.1:...' was not upgraded to websocket, HTTP status code: 403` en `flutter test` | Variables de entorno `HTTP_PROXY` / `HTTPS_PROXY` interceptando el tráfico loopback (`127.0.0.1`) del runner de pruebas. | Limpiar las variables en la sesión de PowerShell antes de correr tests: `$env:HTTP_PROXY=""; $env:HTTPS_PROXY=""; C:\dev\flutter-3.47.7\bin\flutter.bat test`. |
| 6 | `adb shell am force-stop failed: Process timed out` y `Installing ...` congelado | El emulador `Medium_Phone` arrancó con un snapshot lento/corrupto y dejó de responder a `adb`. | Cerrar el emulador, reiniciar `adb` (`adb kill-server` / `adb start-server`), iniciarlo sin snapshot (`emulator.exe -avd Medium_Phone -no-snapshot-load`) y correr el APK ya compilado con `--use-application-binary=build\app\outputs\flutter-apk\app-debug.apk`. |


---

## 9. Guía de Adaptación de la Plantilla a Nuevos Enunciados (Ej. Caso `AppGame` — FIFA)

Esta guía sirve como plantilla operativa cuando se parte del proyecto base (`superhero` o `BookVerseApp`) y se debe adaptar a un nuevo enunciado (como **AppGame**: búsqueda de jugadores por posición, **Patrón BLoC**, **SQLite**, **`SharedPreferences`**, **`Dismissible`** y **modal de edición**).

### 9.1 Qué se debe BORRAR del proyecto anterior

Para que no queden rastros ni errores de compilación del caso previo:
1. **Carpeta del feature anterior:** Eliminar por completo `lib/features/books/` (o `lib/features/home/` si el proyecto anterior tenía todo mezclado en `home`).
2. **ViewModels con `ChangeNotifier` (si el nuevo enunciado exige BLoC):** Eliminar `*_view_model.dart` y reemplazar `ListenableBuilder` por `BlocProvider` / `BlocBuilder`.
3. **Imports antiguos:** Buscar y reemplazar cualquier `import 'package:book_verse_app/...'` o `package:superhero/...` por el nuevo nombre de paquete definido en `pubspec.yaml` (ej. `package:appgame/...`).
4. **Base de datos y recursos previos:**
   - Cambiar el nombre del archivo `.db` en `AppDatabase` (`bookverse.db` → `appgame.db`).
   - Reemplazar `assets/images/branding.png` y los íconos `android/app/src/main/res/mipmap-*/ic_launcher.png`.
5. **Pruebas antiguas:** Actualizar o limpiar `test/widget_test.dart` para que no importe clases eliminadas de `books/`.

---

### 9.2 Checklist Detallado de Cambios por Capa (Qué Poner y Dónde)

#### 1. `pubspec.yaml`
- **`name:`** en minúsculas `snake_case` (ej. `appgame` o `app_game`, nunca mayúsculas).
- **Dependencias base a mantener:** `http`, `get_it`, `sqflite`, `path`.
- **Dependencias nuevas a agregar según enunciado:**
  - `flutter_bloc: ^9.1.0` *(si exige Patrón BLoC obligatorio)*.
  - `shared_preferences: ^2.5.3` *(si pide guardar conteos o configuraciones en preferencias)*.
- Ejecutar `flutter pub get` (o `--offline` si hay problemas de TLS con `pub.dev`).

#### 2. Configuración Android (`android/`)
- **`android/app/build.gradle.kts`:**
  - Actualizar `namespace` y `applicationId` (ej. `"pe.edu.upc.appgame_app"`).
  - Mantener `minSdk = 24`, `JavaVersion.VERSION_17` y `kotlin { compilerOptions { jvmTarget.set(JvmTarget.JVM_17) } }`.
- **`android/app/src/main/AndroidManifest.xml`:**
  - Cambiar `android:label="AppGame"`.
  - Mantener `<uses-permission android:name="android.permission.INTERNET"/>`.

#### 3. Capa `domain` (`lib/features/players/domain/`)
- **`player.dart`:** Definir la entidad limpia en inglés con todos los campos que piden **ambas vistas** (búsqueda y guardados).
- **`player_repository.dart`:** Definir contratos abstractos:
  - `searchPlayers(String position)`
  - `getSelectedPlayers()`
  - `savePlayer(Player player)`
  - `deletePlayer(int id)`
  - `updatePlayerPosition(int id, String newPosition)` *(para edición en modal)*
  - `getSavedPlayersCount()` *(para leer la preferencia)*

#### 4. Capa `infrastructure/remote/` (`lib/features/players/infrastructure/remote/`)
- **`player_api.dart`:**
  - Cambiar `baseUrl` al nuevo endpoint (ej. `https://dev.formandocodigo.com/famous_players.php`).
  - Ajustar el query parameter (`?posicion=...` en lugar de `?q=...`).
  - Verificar si la respuesta JSON es una lista raíz (`jsonDecode(response.body) as List<dynamic>`) o un objeto con clave (`decoded['docs']` / `decoded['results']`).
  - *(Si el servidor académico está caído por DNS, agregar un `try/catch` con lista mock local para poder probar todo el flujo en el emulador).*
- **`player_dto.dart`:** Mapear las llaves exactas del JSON usando `int.tryParse` / `double.tryParse` / `.toString()`.

#### 5. Capa `infrastructure/local/` y Repositorio
- **`app_database.dart`:** Cambiar nombre de BD (`appgame.db`) y tabla SQL (`CREATE TABLE players (...)`).
- **`player_entity.dart`:** `toMap()` y `fromMap()` alineados con las columnas de SQLite.
- **`player_dao.dart`:** Agregar `updatePosition(int id, String newPosition)` usando `db.update('players', {'position': newPosition}, where: 'id = ?', whereArgs: [id])`.
- **`player_preferences.dart` *(nuevo)*:** Encapsular `SharedPreferences` (`setCount(int)` / `getCount()`).
- **`player_repository_impl.dart`:** Inyectar `PlayerApi`, `PlayerDao` y `PlayerPreferences`. Al insertar o eliminar en `_dao`, recalcular el total (`getAllPlayers().length`) y actualizar `_preferences.setCount(...)`.

#### 6. Capa `application/` (`lib/features/players/application/`)
- Crear un caso de uso por operación: `SearchPlayersUseCase`, `GetSelectedPlayersUseCase`, `SavePlayerUseCase`, `DeletePlayerUseCase`, `UpdatePlayerPositionUseCase`.

#### 7. Inyección de Dependencias (`lib/core/service_locator.dart`)
- Reemplazar registros anteriores por `PlayerApi`, `AppDatabase`, `PlayerDao`, `PlayerPreferences`, `PlayerRepositoryImpl` y los 5 casos de uso (`LazySingleton`).
- Registrar los **BLoCs** (`SearchPlayersBloc`, `SelectedPlayersBloc`) como `Factory`.

#### 8. Capa `presentation/` (Migración a Patrón BLoC y Requisitos de UI)
- **`home_page.dart`:**
  - Mostrar `Image.asset('assets/images/branding.png')` y los botones solicitados (*"Search Players"* y *"Players Selected"*).
  - Si el enunciado pide `NavigationDrawer`, incluir `Drawer`; si pide solo botones, dejar los 2 botones.
- **`SearchPlayersBloc` + `search_players_page.dart`:**
  - Eventos: `SearchPlayersEvent(position)`, `SavePlayerEvent(player)`.
  - Estados: `Initial`, `Loading`, `Loaded(players)`, `Error(message)`.
  - `BlocProvider` + `BlocBuilder` mostrando todos los atributos pedidos y el ícono a la derecha para guardar en SQLite.
- **`SelectedPlayersBloc` + `selected_players_page.dart`:**
  - Eventos: `LoadSelectedPlayersEvent`, `DeleteSelectedPlayerEvent(id)`, `UpdatePlayerPositionEvent(id, newPosition)`.
  - Estados: `Loading`, `Loaded(players, savedCount)`, `Error(message)`.
  - Envolver cada tarjeta en **`Dismissible`** (`key: ValueKey(player.id)`) para eliminar al deslizar o al tocar el ícono de basura.
  - Agregar ícono de **editar** que abra un `AlertDialog` con `TextField` para actualizar la posición.
  - Mostrar al **final de la lista** (`itemCount: players.length + 1`) el conteo almacenado en `SharedPreferences`.


---

## 10. Cómo Compilar y Ejecutar el Proyecto en macOS (Mac)

Comandos para la terminal de macOS (`zsh` / `bash`) desde la raíz del proyecto:

### 10.1 Verificación inicial del entorno
1. **Revisar versión de Flutter y herramientas:**
   ```bash
   flutter --version
   flutter doctor
   ```
   > Asegúrate de estar usando Flutter `>=3.44.0` (Dart `>=3.12.0`) para que `sqflite` (`^2.4.5`), AGP `9.1.0` y Kotlin `2.4.0` compilen sin conflictos.
2. **Instalar dependencias y validar el código:**
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   ```
   *(Si `flutter test` da error `403` de WebSocket por proxy en la red, ejecuta: `HTTP_PROXY="" HTTPS_PROXY="" flutter test`).*

---

### 10.2 Ejecutar en Emulador Android (en Mac)
1. **Listar y abrir el emulador Android:**
   ```bash
   flutter emulators
   flutter emulators --launch <ID_DEL_EMULADOR>
   ```
   *(Si el emulador se queda colgado al arrancar con snapshot antiguo, lánzalo limpio desde el SDK de Mac):*
   ```bash
   ~/Library/Android/sdk/emulator/emulator -avd <ID_DEL_EMULADOR> -no-snapshot-load &
   ```
2. **Verificar que `adb` lo detecte como `device`:**
   ```bash
   ~/Library/Android/sdk/platform-tools/adb devices
   ```
   *(Si `adb` se queda congelado o en `offline`, reinícialo con: `~/Library/Android/sdk/platform-tools/adb kill-server && ~/Library/Android/sdk/platform-tools/adb start-server`).*
3. **Compilar y correr la aplicación:**
   ```bash
   flutter run
   ```
   *(Para volver a lanzar rápido sin recompilar Gradle si no cambiaste código nativo):*
   ```bash
   flutter run --use-application-binary=build/app/outputs/flutter-apk/app-debug.apk
   ```

---

### 10.3 Ejecutar en Simulador iOS (Opcional en Mac)
1. **Si el proyecto solo tiene plataforma `android`**, genera el soporte iOS en la raíz del proyecto:
   ```bash
   flutter create --platforms ios .
   ```
2. **Abrir el Simulador de iOS:**
   ```bash
   open -a Simulator
   ```
3. **Instalar Pods (si es la primera vez con `sqflite` / plugins) y correr:**
   ```bash
   cd ios && pod install && cd ..
   flutter run
   ```

---

### 10.4 Limpieza tras cambiar `applicationId`, íconos o SQLite
Si modificaste `namespace`/`applicationId`, agregaste `ic_launcher.png` nuevos o cambiaste la estructura de tablas SQLite en `AppDatabase`:
```bash
flutter clean && flutter pub get && flutter run
```
*(Si ya tenías instalada una versión anterior con distinta estructura de tabla SQLite, desinstala la app del emulador antes de correr para que `onCreate` vuelva a crear la base de datos).*


---

## 11. Reglas de Entrega y Estilo de Código (Sin Rastros ni Comentarios Innecesarios)

1. **Cero rastros de agente o generación automática:** No incluir comentarios autogenerados, marcas, notas de plantilla, `// TODO`, ni metadatos ajenos al proyecto en ningún archivo de código o configuración.
2. **Comentarios solo si el enunciado lo pide:** Si el enunciado solicita explícitamente comentar el código, se agregan comentarios claros y concisos; si **no** lo pide, el código se entrega completamente limpio, sin comentarios.


---

## 12. Ícono de la Aplicación (`ic_launcher`) en Android

Para cumplir con el criterio de **ícono distintivo** (C12) y reemplazar el ícono por defecto de Flutter:

### Dónde se ubica el ícono
1. **Resolución fuente (opcional):** `assets/icon/app_icon.png` (imagen cuadrada `1:1`).
2. **Archivos reales que usa Android:** Reemplazar `ic_launcher.png` en las 5 carpetas dentro de `android/app/src/main/res/`:
   - `mipmap-mdpi/ic_launcher.png` (`48x48` px)
   - `mipmap-hdpi/ic_launcher.png` (`72x72` px)
   - `mipmap-xhdpi/ic_launcher.png` (`96x96` px)
   - `mipmap-xxhdpi/ic_launcher.png` (`144x144` px)
   - `mipmap-xxxhdpi/ic_launcher.png` (`192x192` px)
3. **Verificar `AndroidManifest.xml`:** Confirmar que `<application android:icon="@mipmap/ic_launcher" ...>` apunte a `@mipmap/ic_launcher`.
4. **Si existe `mipmap-anydpi-v26/`:** Si el proyecto tiene archivos XML de adaptive icon (`ic_launcher.xml`), actualizarlos o eliminarlos para que Android tome los PNG de `mipmap-*`.

### Cómo hacer que el emulador muestre el nuevo ícono
Android cachea el ícono en el launcher; si ya habías corrido la app antes, desinstálala primero antes de volver a ejecutar:
```powershell
adb uninstall <applicationId>
flutter run
```


---

## 13. Resumen Maestro Paso a Paso para Resolver Cualquier Caso (Los 6 Cambios Clave)

Cuando te asignen un nuevo enunciado en Flutter partiendo de esta plantilla, sigue este orden exacto para que compile, cumpla la rúbrica y funcione a la primera:

### Cambio 1: `pubspec.yaml` y Dependencias
- Cambia `name:` en minúsculas `snake_case` (ej. `pet_shop`, `appgame`).
- Mantén `http`, `get_it`, `sqflite`, `path`.
- Agrega según lo que pida el enunciado: `flutter_bloc` (si exige BLoC) y/o `shared_preferences` (si pide guardar conteos o preferencias).
- Declara `assets:` si usas imagen de branding.
- Ejecuta `flutter pub get` (o `flutter pub get --offline` si hay error TLS con `pub.dev`).

### Cambio 2: Configuración Android (`android/`)
- **`android/settings.gradle.kts`:** `com.android.application` `9.1.0` y `org.jetbrains.kotlin.android` `2.4.0`.
- **`android/app/build.gradle.kts`:**
  - Actualiza `namespace` y `applicationId` (ej. `pe.edu.upc.pet_shop`).
  - Configura `minSdk = 24`, `JavaVersion.VERSION_17` y `kotlin { compilerOptions { jvmTarget = JvmTarget.JVM_17 } }`.
- **`android/app/src/main/AndroidManifest.xml`:**
  - Agrega `<uses-permission android:name="android.permission.INTERNET"/>`.
  - Cambia `android:label="<NombreApp>"`.

### Cambio 3: Ícono de Aplicación y Branding
- Coloca tu ícono cuadrado (`1:1`) en las **5 carpetas** dentro de `android/app/src/main/res/`:
  - `mipmap-mdpi/ic_launcher.png` (`48x48`)
  - `mipmap-hdpi/ic_launcher.png` (`72x72`)
  - `mipmap-xhdpi/ic_launcher.png` (`96x96`)
  - `mipmap-xxhdpi/ic_launcher.png` (`144x144`)
  - `mipmap-xxxhdpi/ic_launcher.png` (`192x192`)
- Verifica `android:icon="@mipmap/ic_launcher"` en `AndroidManifest.xml` y borra `mipmap-anydpi-v26/` si existe para que no muestre el logo de Flutter.
- Si ya habías corrido la app en el emulador, desinstálala (`adb uninstall <applicationId>`) antes de `flutter run` para limpiar la caché del launcher.

### Cambio 4: API / Endpoints y DTOs (`infrastructure/remote/`)
- Revisa primero el **Swagger / Postman / JSON** del nuevo enunciado para confirmar:
  1. **URL base y ruta** (ej. `GET /api/products`, `POST /api/users/login`, `GET/POST /api/cart`, o `https://openlibrary.org/search.json?q=...`).
  2. **Forma de la respuesta:** si es un objeto (`decoded['results']`, `decoded['docs']`) o un arreglo raíz (`decoded as List`).
  3. **Autenticación:** si usa JWT (`Authorization: Bearer $token`), guarda el token en una clase de sesión (`AuthSession`) registrada como `LazySingleton` en `GetIt` y envíalo en los headers de los endpoints protegidos.
  4. **Credenciales de prueba:** si el enunciado usa login con correo UPC + contraseña autogenerada y el backend de prueba devuelve `Invalid credentials`, verifica o registra el usuario en `/api/users/register` desde Swagger/PowerShell antes de entregar.

### Cambio 5: Dominio, SQLite Local, Casos de Uso y `service_locator.dart`
- **`domain/`:** Define las entidades limpias en inglés y las interfaces `*Repository`.
- **`infrastructure/local/`:** Cambia el nombre de la BD (`petshop.db`, `bookverse.db`, etc.), crea las tablas en `AppDatabase`, actualiza `Entity` (`toMap`/`fromMap`) y `Dao` (`insert`, `delete`, `getAll`, y `update` si pide editar).
- **`application/`:** Crea un `UseCase` por cada operación.
- **`core/service_locator.dart`:** Registra sesiones, APIs, DAOs, repositorios y casos de uso como `LazySingleton`, y los ViewModels/BLoCs como `Factory`.

### Cambio 6: Presentación (`presentation/`) y Regla de Limpieza
- Construye las pantallas según el enunciado en Material Design 3 (`useMaterial3: true`):
  - **Home:** `NavigationDrawer`, botones o `TabBar` (como las 3 pestañas `Products`, `Favorites`, `Cart` en `PetShop`).
  - **Vistas y tarjetas:** Listados con `Card` personalizado (sin `ListTile` si lo prohíben), modales `AlertDialog` de confirmación + `SnackBar` cuando corresponda.
  - **Estado:** `ChangeNotifier` + `ListenableBuilder`, o `flutter_bloc` (`BlocProvider` + `BlocBuilder`) si el enunciado exige BLoC.
- **Limpieza final:** Sin comentarios ni rastros de agente (salvo que el enunciado pida comentar), verificar `flutter analyze` (0 issues) + `flutter test`, y ejecutar `flutter clean` antes de comprimir el `.zip`.

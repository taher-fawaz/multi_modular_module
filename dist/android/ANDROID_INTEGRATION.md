# Android Native Integration Guide

This guide explains how to integrate the Multi Modular Module Flutter project into an Android native application.

## Prerequisites

- Android Studio
- Flutter SDK installed
- Android SDK with minimum API level 21

## Project Structure

This Flutter module is organized with a modular architecture:

```
packages/
├── app/                 # Main app configuration and routing
├── core/               # Shared utilities, network, and base classes
└── features/
    ├── home_feature/   # Home screen with item list
    ├── details_feature/ # Item details screen
    └── settings_feature/ # Settings screen
```

## Integration Steps

### 1. Add Flutter Module to Android Project

In your Android app's `settings.gradle`, add:

```gradle
setBinding(new Binding([gradle: this]))
evaluate(new File(
  settingsDir.parentFile,
  'path/to/multi_modular_module/.android/include_flutter.groovy'
))
```

### 2. Add Module Dependency

In your app's `build.gradle`, add:

```gradle
dependencies {
    implementation project(':flutter')
    // ... other dependencies
}
```

### 3. Initialize Flutter Engine

In your Android Activity:

```java
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.embedding.engine.FlutterEngineCache;
import io.flutter.embedding.engine.dart.DartExecutor;

public class MainActivity extends AppCompatActivity {
    private static final String ENGINE_ID = "multi_modular_engine";
    
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        
        // Initialize Flutter engine
        FlutterEngine flutterEngine = new FlutterEngine(this);
        flutterEngine.getDartExecutor().executeDartEntrypoint(
            DartExecutor.DartEntrypoint.createDefault()
        );
        FlutterEngineCache.getInstance().put(ENGINE_ID, flutterEngine);
    }
    
    private void openFlutterModule() {
        startActivity(
            FlutterActivity
                .withCachedEngine(ENGINE_ID)
                .build(this)
        );
    }
}
```

### 4. Kotlin Integration

For Kotlin projects:

```kotlin
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor

class MainActivity : AppCompatActivity() {
    companion object {
        private const val ENGINE_ID = "multi_modular_engine"
    }
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Initialize Flutter engine
        val flutterEngine = FlutterEngine(this)
        flutterEngine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint.createDefault()
        )
        FlutterEngineCache.getInstance().put(ENGINE_ID, flutterEngine)
    }
    
    private fun openFlutterModule() {
        startActivity(
            FlutterActivity
                .withCachedEngine(ENGINE_ID)
                .build(this)
        )
    }
}
```

## Module Configuration

### Package Information
- **Package Name**: `com.example.multi_modular_module`
- **Minimum SDK**: 21
- **Target SDK**: 35
- **Compile SDK**: 35

### Features Available

1. **Home Feature**: Displays a list of items with navigation to details
2. **Details Feature**: Shows detailed information about selected items
3. **Settings Feature**: User preferences and configuration

### Navigation Routes

- `/home` - Home screen with item list
- `/home/details/:id` - Item details screen
- `/settings` - Settings screen

## Method Channel Communication (Optional)

To communicate between native Android and Flutter:

### Android Side
```java
private static final String CHANNEL = "com.example.multi_modular_module/native";

MethodChannel methodChannel = new MethodChannel(
    flutterEngine.getDartExecutor().getBinaryMessenger(),
    CHANNEL
);

methodChannel.setMethodCallHandler((call, result) -> {
    if (call.method.equals("getNativeData")) {
        result.success("Data from native Android");
    } else {
        result.notImplemented();
    }
});
```

### Flutter Side
```dart
static const platform = MethodChannel('com.example.multi_modular_module/native');

Future<String> getNativeData() async {
  try {
    final String result = await platform.invokeMethod('getNativeData');
    return result;
  } on PlatformException catch (e) {
    return "Failed to get native data: '${e.message}'";
  }
}
```

## Building the Module

1. Navigate to the Flutter module directory:
   ```bash
   cd path/to/multi_modular_module
   ```

2. Get dependencies:
   ```bash
   flutter pub get
   ```

3. Build the module:
   ```bash
   flutter build aar
   ```

## Troubleshooting

### Common Issues

1. **Build Errors**: Ensure Flutter SDK is properly installed and PATH is configured
2. **Dependency Conflicts**: Check that Android SDK versions match between your app and the Flutter module
3. **Memory Issues**: Consider using cached Flutter engines for better performance

### Performance Optimization

- Use `FlutterEngineCache` to reuse Flutter engines
- Implement proper lifecycle management
- Consider using Flutter fragments for better integration

## Support

For issues related to this Flutter module, please check:
- Flutter documentation: https://flutter.dev/docs
- Android integration guide: https://flutter.dev/docs/development/add-to-app
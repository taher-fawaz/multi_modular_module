@echo off
echo Building Flutter Module for Android Integration...
echo.

REM Check if Flutter is installed
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Flutter is not installed or not in PATH
    echo Please install Flutter and add it to your PATH
    pause
    exit /b 1
)

echo Step 1: Getting dependencies...
flutter pub get
if %errorlevel% neq 0 (
    echo Error: Failed to get dependencies
    pause
    exit /b 1
)

echo.
echo Step 2: Running code generation...
flutter packages pub run build_runner build --delete-conflicting-outputs
if %errorlevel% neq 0 (
    echo Warning: Code generation failed, continuing...
)

echo.
echo Step 3: Building Android AAR...
flutter build aar --no-debug --no-profile
if %errorlevel% neq 0 (
    echo Error: Failed to build AAR
    pause
    exit /b 1
)

echo.
echo Step 4: Creating distribution folder...
if not exist "dist" mkdir dist
if not exist "dist\android" mkdir dist\android

echo.
echo Step 5: Copying build artifacts...
copy "build\host\outputs\repo" "dist\android\repo" /Y >nul 2>&1
xcopy "build\host\outputs\repo" "dist\android\repo" /E /I /Y >nul 2>&1

echo.
echo Step 6: Copying integration files...
copy "ANDROID_INTEGRATION.md" "dist\android\" /Y >nul 2>&1
copy ".android\include_flutter.groovy" "dist\android\" /Y >nul 2>&1

echo.
echo ========================================
echo Flutter Module Build Complete!
echo ========================================
echo.
echo Build artifacts are available in: dist\android
echo.
echo Next steps:
echo 1. Copy the dist\android folder to your Android project
echo 2. Follow the instructions in ANDROID_INTEGRATION.md
echo 3. Add the module dependency to your Android app
echo.
echo For detailed integration steps, see: dist\android\ANDROID_INTEGRATION.md
echo.
pause
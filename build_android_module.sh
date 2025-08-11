#!/bin/bash

echo "Building Flutter Module for Android Integration..."
echo

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "Error: Flutter is not installed or not in PATH"
    echo "Please install Flutter and add it to your PATH"
    exit 1
fi

echo "Step 1: Getting dependencies..."
flutter pub get
if [ $? -ne 0 ]; then
    echo "Error: Failed to get dependencies"
    exit 1
fi

echo
echo "Step 2: Running code generation..."
flutter packages pub run build_runner build --delete-conflicting-outputs
if [ $? -ne 0 ]; then
    echo "Warning: Code generation failed, continuing..."
fi

echo
echo "Step 3: Building Android AAR..."
flutter build aar --no-debug --no-profile
if [ $? -ne 0 ]; then
    echo "Error: Failed to build AAR"
    exit 1
fi

echo
echo "Step 4: Creating distribution folder..."
mkdir -p dist/android

echo
echo "Step 5: Copying build artifacts..."
cp -r build/host/outputs/repo dist/android/ 2>/dev/null || true

echo
echo "Step 6: Copying integration files..."
cp ANDROID_INTEGRATION.md dist/android/ 2>/dev/null || true
cp .android/include_flutter.groovy dist/android/ 2>/dev/null || true

echo
echo "========================================"
echo "Flutter Module Build Complete!"
echo "========================================"
echo
echo "Build artifacts are available in: dist/android"
echo
echo "Next steps:"
echo "1. Copy the dist/android folder to your Android project"
echo "2. Follow the instructions in ANDROID_INTEGRATION.md"
echo "3. Add the module dependency to your Android app"
echo
echo "For detailed integration steps, see: dist/android/ANDROID_INTEGRATION.md"
echo
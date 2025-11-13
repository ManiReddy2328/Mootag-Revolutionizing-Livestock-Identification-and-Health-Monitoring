# MooTag NFC Reader

A Flutter application for reading NFC tags and managing data with Supabase integration.

## Features

- Check NFC availability on the device
- Start/stop NFC scanning
- Read NDEF records from NFC tags
- Display NFC tag data in a user-friendly interface
- Supabase integration for data management
- Table selection and data viewing
- Remark submission functionality

## Prerequisites

Before setting up this project, make sure you have:

1. **Flutter SDK** (version 3.9.2 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Verify installation: `flutter doctor`

2. **Android Studio** (for Android development)
   - Download from: https://developer.android.com/studio

3. **Xcode** (for iOS development - macOS only)
   - Available on Mac App Store

4. **Physical Device** with NFC support
   - This app cannot run on emulators due to NFC requirements

## Quick Setup Guide

### 1. Clone/Download the Project
```bash
# If using git
git clone <repository-url>
cd mootag_nfc

# Or extract the project folder if shared as zip
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Platform-Specific Setup

#### Android Setup
The Android configuration is already set up with:
- NFC permissions
- Minimum SDK version 19
- NFC hardware feature requirement

#### iOS Setup (macOS only)
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select the Runner project
3. Go to "Signing & Capabilities"
4. Click "+ Capability" and add "Near Field Communication Tag Reading"
5. The `Info.plist` is already configured with NFC usage description

### 4. Run the Application
```bash
# For Android
flutter run

# For iOS (macOS only)
flutter run -d ios
```

## Dependencies

- `flutter` - Flutter SDK
- `nfc_manager: ^4.1.1` - Core NFC functionality
- `nfc_manager_ndef: ^1.1.0` - NDEF abstraction layer
- `supabase_flutter: ^2.5.6` - Supabase integration
- `cupertino_icons: ^1.0.8` - iOS-style icons

## Project Structure

```
mootag_nfc/
├── lib/
│   └── main.dart          # Main application code
├── android/               # Android-specific files
├── ios/                   # iOS-specific files
├── web/                   # Web-specific files
├── windows/               # Windows-specific files
├── linux/                 # Linux-specific files
├── macos/                 # macOS-specific files
├── test/                  # Test files
├── pubspec.yaml           # Project dependencies
└── README.md              # This file
```

## Usage

1. Run the app on a physical device with NFC capabilities
2. Tap "Start Scanning" to begin NFC detection
3. Bring an NFC tag close to the device
4. The app will automatically read and display the tag data
5. Use the table selection feature to view different data sets
6. Submit remarks for NFC tag data
7. Tap "Stop Scanning" to end the session

## Troubleshooting

### Common Issues

1. **"NFC not available" error**
   - Ensure your device has NFC hardware
   - Check if NFC is enabled in device settings
   - Some devices require NFC to be enabled in settings

2. **Build errors**
   - Run `flutter clean` then `flutter pub get`
   - Ensure Flutter SDK is up to date: `flutter upgrade`
   - Check `flutter doctor` for any configuration issues

3. **iOS build issues**
   - Ensure Xcode is properly installed and updated
   - Check iOS deployment target compatibility
   - Verify signing certificates in Xcode

4. **Android build issues**
   - Ensure Android SDK is properly installed
   - Check Android SDK build tools version
   - Verify device/emulator is connected: `flutter devices`

### Getting Help

If you encounter issues:
1. Check the Flutter documentation: https://flutter.dev/docs
2. Run `flutter doctor` to diagnose setup issues
3. Check the console output for specific error messages

## Development Notes

- This app requires a physical device with NFC support
- Emulators cannot be used for testing NFC functionality
- The app integrates with Supabase for data management
- NFC permissions are automatically configured for both platforms

## Testing

This app must be tested on a physical device as emulators do not support NFC functionality.

## Requirements

- Flutter SDK (3.9.2+)
- Physical Android or iOS device with NFC support
- NFC tags for testing
- Internet connection (for Supabase integration)

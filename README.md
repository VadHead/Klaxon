# Klaxon - Garmin Connect IQ Bike Horn App

A simple and effective bike horn application for Garmin Edge cycling computers that provides audible alerts with customizable tone patterns.

## Features

- **Six Tone Patterns**: Choose from six different horn sound patterns
- **Visual Feedback**: Animated button with color changes during horn activation
- **Glance View Support**: Quick access from the glance view
- **Multi-language Support**: Available in 36 languages
- **Optimized Performance**: Lightweight and efficient code structure

## Supported Devices

- Garmin Edge 540
- Garmin Edge 830
- Garmin Edge 840
- Garmin Edge 1040
- Garmin Edge Explore 2
- Garmin Edge MTB

## Installation

### Prerequisites

- Garmin Connect IQ SDK 3.0 or later
- Compatible Garmin Edge device
- Garmin Express or Garmin Connect Mobile app

### Building from Source

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd Klaxon
   ```

2. Build the application using the Connect IQ SDK:
   ```bash
   monkeyc -o Klaxon.prg -m manifest.xml -z resources/drawables/drawables.xml -z resources/strings/strings.xml -z resources/settings/settings.xml -z resources/settings/properties.xml source/*.mc
   ```

3. Install the generated `.prg` file to your device using Garmin Express or Connect IQ Store Manager.

### Installing Pre-built Version

1. Download the latest release from the releases section
2. Copy the `.prg` file to your device using Garmin Express
3. Or install directly through the Connect IQ Store

## Usage

### Basic Operation

1. **Activate Horn**: Tap anywhere on the screen to sound the horn or press Menu
2. **Change Tone**: Press the menu button to select from three different tone patterns
3. **Visual Feedback**: The button changes color (blue to red) when the horn is active

### Tone Patterns

- **Tone 1**: High-pitched ascending pattern (3000-4000-5000 Hz)
- **Tone 2**: Mid-range ascending pattern (2000-3000-4000 Hz)
- **Tone 3**: High-pitched tight pattern (3500-4000-4500 Hz)
- **Tone 4**: Extended high-pitched pattern (3000-3500-4000-4500 Hz)
- **Tone 5**: Low to high sweep pattern (1500-2500-3500-4500 Hz)
- **Tone 6**: Rapid alert pattern (4000-4500-4000-4500 Hz)

### Settings

Access the settings through your device's Connect IQ app settings:
- **Tone Selection**: Choose your preferred horn tone pattern

## Technical Details

### Architecture

The application follows a clean MVC architecture:

- **KlaxonApp**: Main application entry point and lifecycle management
- **KlaxonView**: Main UI view with visual feedback and bitmap rendering
- **KlaxonDelegate**: Input handling and tone generation logic
- **KlaxonGlanceView**: Simplified glance view for quick access
- **KlaxonMenuDelegate**: Settings menu interaction handling

### Code Optimizations

Recent optimizations include:

- **Reduced Code Duplication**: Tone profile generation consolidated into reusable functions
- **Memory Management**: Efficient bitmap loading and cleanup
- **Removed Unused Resources**: Eliminated unused layout files and properties
- **Import Optimization**: Added missing imports and removed redundant code

### File Structure

```
Klaxon/
├── source/
│   ├── KlaxonApp.mc           # Main application class
│   ├── KlaxonView.mc          # Primary view with horn button
│   ├── KlaxonDelegate.mc      # Input handling and tone generation
│   ├── KlaxonGlanceView.mc    # Glance view implementation
│   └── KlaxonMenuDelegate.mc  # Settings menu handling
├── resources/
│   ├── drawables/
│   │   ├── drawables.xml      # Drawable resource definitions
│   │   ├── horn.png           # Main horn icon
│   │   ├── horn_small.png     # Small horn icon for glance view
│   │   └── launcher_icon.svg  # App launcher icon
│   ├── strings/
│   │   ├── strings.xml        # Default English strings
│   └── resources-<locale>/strings/strings.xml  # Localized strings (36 languages)
│   └── settings/
│       ├── settings.xml       # Settings UI definition
│       └── properties.xml     # Default property values
├── manifest.xml               # App manifest and device compatibility
├── monkey.jungle             # Build configuration
└── README.md                 # This file
```

## Development

### Requirements

- Connect IQ SDK 3.2+
- Visual Studio Code with Connect IQ extension (recommended)
- Garmin device or simulator for testing

### Building

```bash
# Build for all supported devices
monkeyc -o bin/Klaxon.prg -m manifest.xml -z resources/**/*.xml source/*.mc

# Build for specific device (e.g., Edge 840)
monkeyc -d edge840 -o bin/edge840_Klaxon.prg -m manifest.xml -z resources/**/*.xml source/*.mc
```

### Testing

```bash
# Run in simulator
connectiq

# Run unit tests (if available)
monkeyc -t -o bin/test.prg -m manifest.xml source/*.mc
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style

- Follow Connect IQ MonkeyC conventions
- Use meaningful variable and function names
- Add comments for complex logic
- Maintain consistent indentation (4 spaces)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Changelog

### Version 0.4.0
- Updated device support to focus exclusively on Garmin Edge series devices (540, 830, 840, 1040, Explore 2, MTB)
- Removed compatibility with Fenix, Forerunner, and Venu devices due to the low volume of the ring

### Version 0.3.0
- Added fallback tone for devices without custom ToneProfile support (fixes no sound on Edge 850)
- Added support for Edge 830 (changed app type to watch-app, lowered minApiLevel to 3.0.0)
- Updated supported devices list to include Edge 830

### Version 0.2.0
- Added three additional tone patterns (Tones 4-6)
- Expanded multi-language support to 36 languages
- Updated string resources for all locales

### Version 0.1.0
- Initial release
- Three customizable tone patterns
- Glance view support
- Multi-language support (English/Ukrainian)
- Code optimizations and cleanup

## Support

For issues, feature requests, or questions:

1. Check the [Issues](../../issues) section
2. Create a new issue with detailed description
3. Include device model and Connect IQ version

## Acknowledgments

- Garmin for the Connect IQ platform
- Connect IQ developer community for resources and examples
- Beta testers for feedback and suggestions
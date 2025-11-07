# Login Feed App

A Flutter application featuring a custom-designed login interface with a comprehensive theme system.

## Features

- **Custom Theme System**: Complete design system with carefully crafted colors, typography, and component styling
- **Login Interface**: Secure authentication screen with form validation
- **Feed Page**: Post-login destination page
- **Atomic Design Architecture**: Organized component structure (atoms, molecules, organisms, pages)

## Theme Documentation

### Color Palette

The app uses a carefully designed color scheme that maintains excellent contrast and accessibility:

- **Primary Color**: `#6200EE` (Deep Purple) - Used for primary actions, app bars, and key interactive elements
- **Primary Variant**: `#3700B3` (Darker Purple) - For hover states and emphasized elements
- **Secondary Color**: `#03DAC6` (Teal) - For secondary actions and accents
- **Secondary Variant**: `#018786` (Darker Teal) - For secondary hover states
- **Background**: `#FFFFFF` (White) - Main screen background for optimal readability
- **Surface**: `#FFFFFF` (White) - Card and surface backgrounds
- **Error**: `#B00020` (Red) - Error states and validation messages
- **On Primary**: `#FFFFFF` (White) - Text/icons on primary colored backgrounds
- **On Secondary**: `#000000` (Black) - Text/icons on secondary colored backgrounds
- **On Background**: `#000000` (Black) - Primary text color
- **On Surface**: `#000000` (Black) - Text on surface elements
- **On Error**: `#FFFFFF` (White) - Text on error backgrounds

### Typography System

The theme includes a complete text hierarchy following Material Design 3 guidelines:

- **Display Styles**: Large headlines (96sp, 60sp, 48sp) for major headings
- **Headline Styles**: Medium headlines (34sp, 24sp, 20sp) for section headers
- **Title Styles**: Smaller titles (16sp, 14sp) for subtitles and labels
- **Body Styles**: Main content text (16sp, 14sp) with optimized line heights
- **Label Styles**: Button and input text (14sp, 12sp, 10sp)
- **All text styles** use the `onBackground` color for consistent readability

### Component Theming

#### App Bar Theme
- **Background**: Primary color (`#6200EE`)
- **Foreground**: On primary color (white) for text and icons
- **Elevation**: 4.0 for subtle depth

#### Scaffold Background
- **Background**: Pure white for maximum contrast with text content

#### Input Fields
- **Border**: Primary color outline with 8px border radius
- **Focused Border**: Primary color with 2px width for clear focus indication
- **Label Style**: On background color for labels
- **Hint Style**: On background color with 60% opacity for subtle hints

#### Buttons
- **Background**: Primary color for elevated buttons
- **Foreground**: On primary color (white) for text
- **Shape**: 8px rounded corners for modern appearance
- **Text Style**: Custom button typography with 14sp font size

### Theme Application

The theme is applied globally through the `MaterialApp` widget in `lib/main.dart`:

```dart
MaterialApp(
  theme: AppTheme.themeData,
  // ... other properties
)
```

All components automatically inherit the theme properties, ensuring consistent styling throughout the app.

### Accessibility Considerations

- **Contrast Ratios**: All color combinations meet WCAG accessibility standards
- **Color Usage**: Semantic color usage (primary for actions, error for problems, etc.)
- **Typography**: Clear hierarchy and readable font sizes
- **Focus States**: Clear visual feedback for interactive elements

## Project Structure

```
lib/
├── atoms/           # Basic UI components (buttons, text fields)
├── molecules/       # Composite components (login form)
├── organisms/       # Complex components (login screen)
├── pages/          # Page-level components
├── themes/         # Theme definitions
└── main.dart       # App entry point
```

## Getting Started

1. **Prerequisites**: Flutter SDK installed and configured
2. **Clone the repository**
3. **Install dependencies**: `flutter pub get`
4. **Run the app**: `flutter run`

## Development

- **Login Credentials**: `admin` / `password` (hardcoded for demo purposes)
- **Platform Support**: iOS, Android, Web, Desktop
- **Architecture**: Follows atomic design principles for maintainable code

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design 3 Guidelines](https://material.io/design)
- [Flutter Theming Guide](https://docs.flutter.dev/cookbook/design/themes)

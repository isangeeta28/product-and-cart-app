# Shared Widgets

This directory contains reusable widgets that are shared across different features of the app.

## AppDrawer

The `AppDrawer` is a comprehensive side menu that provides easy access to app settings, navigation, and information.

### Features

- ✅ **Language Selection** - Switch between English and Hindi
- ✅ **Theme Options** - Light, Dark, and System themes
- ✅ **Quick Navigation** - Direct access to Home and Cart
- ✅ **App Information** - Version and developer details
- ✅ **Professional Design** - Beautiful gradient background and modern UI
- ✅ **Localization Support** - All text is properly localized

### Usage

Simply add the drawer to any Scaffold:

```dart
Scaffold(
  drawer: const AppDrawer(),
  appBar: AppBar(...),
  body: YourContent(),
)
```

### What's Inside

1. **Header Section**
   - App logo and name
   - Tagline: "Your Shopping Companion"

2. **Language Section**
   - English option with native name
   - Hindi option with native name (हिंदी)
   - Visual indicators for selected language

3. **Theme Section**
   - Light theme option
   - Dark theme option
   - System theme option
   - Visual indicators for current theme

4. **Navigation Section**
   - Home page link
   - Cart page link
   - Arrow indicators for navigation

5. **App Information Section**
   - App version display
   - Developer information

6. **Footer**
   - "Made with ❤️ for you" message

### Integration

The drawer is automatically integrated into:
- Home page (`/`)
- Cart page (`/cart`)
- Product detail page (`/product/:id`)

### Benefits

- **Cleaner App Bar** - Removed settings and theme buttons
- **Better UX** - All settings in one organized location
- **Consistent Navigation** - Same drawer across all pages
- **Professional Look** - Modern Material 3 design
- **Easy Access** - Swipe from left edge or tap hamburger menu

### How to Open

Users can open the drawer by:
1. Tapping the hamburger menu (☰) in the app bar
2. Swiping from the left edge of the screen
3. Using the drawer gesture on mobile devices

### Customization

To customize the drawer:
1. Modify the `AppDrawer` class in `lib/shared/widgets/app_drawer.dart`
2. Add new sections by following the existing pattern
3. Update the localization files for new text
4. Test on different screen sizes and orientations 
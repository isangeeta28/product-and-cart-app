# Localization System

This directory contains the localization system for the Mini E-Commerce app, supporting English and Hindi languages.

## Files Structure

```
lib/core/localization/
├── app_en.arb          # English localization strings
├── app_hi.arb          # Hindi localization strings
├── app_localizations.dart  # Main localization service
├── bloc/
│   └── language_bloc.dart  # Language state management
├── l10n.dart           # Helper class for easy localization
└── README.md           # This file
```

## Features

- ✅ **English & Hindi Support** - Full localization for both languages
- ✅ **Dynamic Language Switching** - Change language at runtime
- ✅ **Persistent Language Selection** - Language choice is saved
- ✅ **Easy-to-Use API** - Simple methods to get localized strings
- ✅ **BLoC State Management** - Reactive language changes throughout the app

## How to Use

### 1. Basic Localization

```dart
import 'package:your_app/core/localization/l10n.dart';

// Get localized text
Text(L10n.getHomeTitle(context))        // "Products" or "उत्पाद"
Text(L10n.getCartTitle(context))        // "Cart" or "कार्ट"
Text(L10n.getAddToCart(context))        // "Add to Cart" or "कार्ट में जोड़ें"
```

### 2. Language Detection

```dart
// Check current language
if (L10n.isHindi(context)) {
  // Show Hindi-specific content
} else if (L10n.isEnglish(context)) {
  // Show English-specific content
}

// Get current language code
String langCode = L10n.getLanguageCode(context); // "en" or "hi"
```

### 3. Dynamic Language Switching

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_app/core/localization/bloc/language_bloc.dart';

// Change to Hindi
context.read<LanguageBloc>().add(ChangeLanguage('hi'));

// Change to English
context.read<LanguageBloc>().add(ChangeLanguage('en'));
```

### 4. Accessing Language State

```dart
BlocBuilder<LanguageBloc, LanguageState>(
  builder: (context, state) {
    if (state is LanguageLoaded) {
      return Text('Current language: ${state.currentLanguageCode}');
    }
    return CircularProgressIndicator();
  },
)
```

## Adding New Languages

### 1. Create Language File

Create a new `.arb` file (e.g., `app_fr.arb` for French):

```json
{
  "@@locale": "fr",
  "appName": "Mini E-Commerce",
  "homeTitle": "Produits",
  "cartTitle": "Panier"
}
```

### 2. Update AppLocalizations

Add the new locale to `app_localizations.dart`:

```dart
static const List<Locale> _supportedLocales = [
  Locale('en', 'US'),
  Locale('hi', 'IN'),
  Locale('fr', 'FR'),  // Add this line
];
```

### 3. Update L10n Helper

Add new language support to `l10n.dart`:

```dart
static String getHomeTitle(BuildContext context) {
  return getText(context, {
    'en': 'Products',
    'hi': 'उत्पाद',
    'fr': 'Produits',  // Add this line
  });
}
```

## Adding New Strings

### 1. Update ARB Files

Add the new string to both language files:

**app_en.arb:**
```json
{
  "newString": "New String in English"
}
```

**app_hi.arb:**
```json
{
  "newString": "नई स्ट्रिंग हिंदी में"
}
```

### 2. Add to L10n Helper

```dart
static String getNewString(BuildContext context) {
  return getText(context, {
    'en': 'New String in English',
    'hi': 'नई स्ट्रिंग हिंदी में',
  });
}
```

## Best Practices

1. **Always use L10n helper** instead of hardcoded strings
2. **Provide fallbacks** for missing translations
3. **Test both languages** during development
4. **Keep translations consistent** across the app
5. **Use context-aware localization** for dynamic content

## Example Usage in Widgets

```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          L10n.getHomeTitle(context),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        ElevatedButton(
          onPressed: () {},
          child: Text(L10n.getAddToCart(context)),
        ),
        if (L10n.isHindi(context))
          Text('हिंदी में विशेष सामग्री'),
      ],
    );
  }
}
```

## Troubleshooting

### Language Not Changing
- Ensure `LanguageBloc` is provided in the widget tree
- Check that `ChangeLanguage` event is dispatched correctly
- Verify the locale is properly set in `MaterialApp`

### Missing Translations
- Check that all strings exist in both `.arb` files
- Ensure the string keys match exactly
- Verify the locale codes are correct

### Build Errors
- Run `flutter clean` and `flutter pub get`
- Check for syntax errors in `.arb` files
- Ensure all imports are correct 
import 'package:flutter/material.dart';

class L10n {
  static const String _defaultLanguage = 'en';
  
  static String getLanguageCode(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return locale.languageCode;
  }
  
  static bool isHindi(BuildContext context) {
    return getLanguageCode(context) == 'hi';
  }
  
  static bool isEnglish(BuildContext context) {
    return getLanguageCode(context) == 'en';
  }
  
  // Helper method to get localized text based on current language
  static String getText(BuildContext context, Map<String, String> texts) {
    final languageCode = getLanguageCode(context);
    return texts[languageCode] ?? texts[_defaultLanguage] ?? texts.values.first;
  }
  
  // Common localized strings
  static String getAppName(BuildContext context) {
    return getText(context, {
      'en': 'Mini E-Commerce',
      'hi': 'मिनी ई-कॉमर्स',
    });
  }
  
  static String getHomeTitle(BuildContext context) {
    return getText(context, {
      'en': 'Products',
      'hi': 'उत्पाद',
    });
  }
  
  static String getCartTitle(BuildContext context) {
    return getText(context, {
      'en': 'Cart',
      'hi': 'कार्ट',
    });
  }
  
  static String getProductDetailTitle(BuildContext context) {
    return getText(context, {
      'en': 'Product Details',
      'hi': 'उत्पाद विवरण',
    });
  }
  
  static String getSearchHint(BuildContext context) {
    return getText(context, {
      'en': 'Search products...',
      'hi': 'उत्पाद खोजें...',
    });
  }
  
  static String getAddToCart(BuildContext context) {
    return getText(context, {
      'en': 'Add to Cart',
      'hi': 'कार्ट में जोड़ें',
    });
  }
  
  static String getRemoveFromCart(BuildContext context) {
    return getText(context, {
      'en': 'Remove from Cart',
      'hi': 'कार्ट से हटाएं',
    });
  }
  
  static String getQuantity(BuildContext context) {
    return getText(context, {
      'en': 'Quantity',
      'hi': 'मात्रा',
    });
  }
  
  static String getPrice(BuildContext context) {
    return getText(context, {
      'en': 'Price',
      'hi': 'कीमत',
    });
  }
  
  static String getTotal(BuildContext context) {
    return getText(context, {
      'en': 'Total',
      'hi': 'कुल',
    });
  }
  
  static String getSubtotal(BuildContext context) {
    return getText(context, {
      'en': 'Subtotal',
      'hi': 'उप-कुल',
    });
  }
  
  static String getCheckout(BuildContext context) {
    return getText(context, {
      'en': 'Proceed to Checkout',
      'hi': 'चेकआउट के लिए आगे बढ़ें',
    });
  }
  
  static String getClearCart(BuildContext context) {
    return getText(context, {
      'en': 'Clear Cart',
      'hi': 'कार्ट खाली करें',
    });
  }
  
  static String getStartShopping(BuildContext context) {
    return getText(context, {
      'en': 'Start Shopping',
      'hi': 'खरीदारी शुरू करें',
    });
  }
  
  static String getYourCartIsEmpty(BuildContext context) {
    return getText(context, {
      'en': 'Your cart is empty',
      'hi': 'आपकी कार्ट खाली है',
    });
  }
  
  static String getEmptyCartMessage(BuildContext context) {
    return getText(context, {
      'en': 'Add some products to your cart to get started',
      'hi': 'शुरू करने के लिए अपनी कार्ट में कुछ उत्पाद जोड़ें',
    });
  }
  
  static String getCartSummary(BuildContext context) {
    return getText(context, {
      'en': 'Cart Summary',
      'hi': 'कार्ट सारांश',
    });
  }
  
  static String getItems(BuildContext context, int count) {
    if (count == 1) {
      return getText(context, {
        'en': 'item',
        'hi': 'वस्तु',
      });
    } else {
      return getText(context, {
        'en': 'items',
        'hi': 'वस्तुएं',
      });
    }
  }
  
  static String getRemoveItem(BuildContext context) {
    return getText(context, {
      'en': 'Remove Item',
      'hi': 'वस्तु हटाएं',
    });
  }
  
  static String getRemoveItemMessage(BuildContext context, String productTitle) {
    return getText(context, {
      'en': 'Remove "$productTitle" from your cart?',
      'hi': 'क्या आप "$productTitle" को अपनी कार्ट से हटाना चाहते हैं?',
    });
  }
  
  static String getClearCartMessage(BuildContext context) {
    return getText(context, {
      'en': 'Are you sure you want to remove all items from your cart?',
      'hi': 'क्या आप वाकई अपनी कार्ट से सभी वस्तुओं को हटाना चाहते हैं?',
    });
  }
  
  static String getCheckoutMessage(BuildContext context) {
    return getText(context, {
      'en': 'Checkout functionality is coming soon! Stay tuned for updates.',
      'hi': 'चेकआउट फ़ंक्शनैलिटी जल्द ही आ रही है! अपडेट के लिए बने रहें।',
    });
  }
  
  static String getCancel(BuildContext context) {
    return getText(context, {
      'en': 'Cancel',
      'hi': 'रद्द करें',
    });
  }
  
  static String getClear(BuildContext context) {
    return getText(context, {
      'en': 'Clear',
      'hi': 'खाली करें',
    });
  }
  
  static String getRemove(BuildContext context) {
    return getText(context, {
      'en': 'Remove',
      'hi': 'हटाएं',
    });
  }
  
  static String getOk(BuildContext context) {
    return getText(context, {
      'en': 'OK',
      'hi': 'ठीक है',
    });
  }
  
  static String getRetry(BuildContext context) {
    return getText(context, {
      'en': 'Retry',
      'hi': 'पुनः प्रयास करें',
    });
  }
  
  static String getSomethingWentWrong(BuildContext context) {
    return getText(context, {
      'en': 'Something went wrong',
      'hi': 'कुछ गलत हो गया',
    });
  }
  
  static String getNetworkError(BuildContext context) {
    return getText(context, {
      'en': 'Network error. Please check your connection.',
      'hi': 'नेटवर्क त्रुटि। कृपया अपना कनेक्शन जांचें।',
    });
  }
  
  static String getGeneralError(BuildContext context) {
    return getText(context, {
      'en': 'Something went wrong. Please try again.',
      'hi': 'कुछ गलत हो गया। कृपया पुनः प्रयास करें।',
    });
  }
  
  static String getNoProductsAvailable(BuildContext context) {
    return getText(context, {
      'en': 'No products available.',
      'hi': 'कोई उत्पाद उपलब्ध नहीं है।',
    });
  }
  
  static String getProductAddedToCart(BuildContext context) {
    return getText(context, {
      'en': 'Product added to cart!',
      'hi': 'उत्पाद कार्ट में जोड़ा गया!',
    });
  }
  
  static String getProductRemovedFromCart(BuildContext context) {
    return getText(context, {
      'en': 'Product removed from cart!',
      'hi': 'उत्पाद कार्ट से हटा दिया गया!',
    });
  }
  
  static String getLoading(BuildContext context) {
    return getText(context, {
      'en': 'Loading...',
      'hi': 'लोड हो रहा है...',
    });
  }
  
  static String getError(BuildContext context) {
    return getText(context, {
      'en': 'Error',
      'hi': 'त्रुटि',
    });
  }
  
  static String getUnknownState(BuildContext context) {
    return getText(context, {
      'en': 'Unknown state',
      'hi': 'अज्ञात स्थिति',
    });
  }
  
  static String getInitialStateLoading(BuildContext context) {
    return getText(context, {
      'en': 'Initial state - loading cart...',
      'hi': 'प्रारंभिक स्थिति - कार्ट लोड हो रहा है...',
    });
  }
  
  static String getLoadingCart(BuildContext context) {
    return getText(context, {
      'en': 'Loading cart...',
      'hi': 'कार्ट लोड हो रहा है...',
    });
  }
  
  static String getCartHasItems(BuildContext context, int itemCount) {
    return getText(context, {
      'en': 'Cart has $itemCount items',
      'hi': 'कार्ट में $itemCount वस्तुएं हैं',
    });
  }
  
  static String getLanguage(BuildContext context) {
    return getText(context, {
      'en': 'Language',
      'hi': 'भाषा',
    });
  }
  
  static String getEnglish(BuildContext context) {
    return getText(context, {
      'en': 'English',
      'hi': 'अंग्रेज़ी',
    });
  }
  
  static String getHindi(BuildContext context) {
    return getText(context, {
      'en': 'Hindi',
      'hi': 'हिंदी',
    });
  }
  
  static String getSettings(BuildContext context) {
    return getText(context, {
      'en': 'Settings',
      'hi': 'सेटिंग्स',
    });
  }
  
  static String getTheme(BuildContext context) {
    return getText(context, {
      'en': 'Theme',
      'hi': 'थीम',
    });
  }
  
  static String getLight(BuildContext context) {
    return getText(context, {
      'en': 'Light',
      'hi': 'हल्का',
    });
  }
  
  static String getDark(BuildContext context) {
    return getText(context, {
      'en': 'Dark',
      'hi': 'गहरा',
    });
  }
  
  static String getSystem(BuildContext context) {
    return getText(context, {
      'en': 'System',
      'hi': 'सिस्टम',
    });
  }
  
  static String getDescription(BuildContext context) {
    return getText(context, {
      'en': 'Description',
      'hi': 'विवरण',
    });
  }
  
  static String getViewCart(BuildContext context) {
    return getText(context, {
      'en': 'View Cart',
      'hi': 'कार्ट देखें',
    });
  }
} 
class AppConstants {
  // API Endpoints
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';
  
  // App Colors
  static const int primaryColorValue = 0xFF2196F3;
  static const int secondaryColorValue = 0xFFFF9800;
  static const int backgroundColorValue = 0xFFF5F5F5;
  static const int surfaceColorValue = 0xFFFFFFFF;
  static const int errorColorValue = 0xFFF44336;
  static const int successColorValue = 0xFF4CAF50;
  
  // App Strings
  static const String appName = 'Mini E-Commerce';
  static const String homeTitle = 'Products';
  static const String cartTitle = 'Cart';
  static const String productDetailTitle = 'Product Details';
  static const String settingsTitle = 'Settings';
  
  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // Storage Keys
  static const String cartStorageKey = 'cart_items';
  static const String themeStorageKey = 'theme_mode';
  static const String languageStorageKey = 'language_code';
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String generalErrorMessage = 'Something went wrong. Please try again.';
  static const String noProductsMessage = 'No products available.';
  static const String emptyCartMessage = 'Your cart is empty.';
  
  // Success Messages
  static const String addedToCartMessage = 'Product added to cart!';
  static const String removedFromCartMessage = 'Product removed from cart!';
} 
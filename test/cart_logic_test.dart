import 'package:flutter_test/flutter_test.dart';
import 'package:testassignmetapp/features/cart/domain/entities/cart_item.dart';
import 'package:testassignmetapp/features/products/domain/entities/product.dart';

void main() {
  group('Cart Logic Tests', () {
    late Product testProduct;
    late CartItem testCartItem;

    setUp(() {
      testProduct = const Product(
        id: 1,
        title: 'Test Product',
        price: 29.99,
        description: 'A test product for testing',
        category: 'Test Category',
        image: 'https://test.com/image.jpg',
        rating: Rating(rate: 4.5, count: 100),
      );

      testCartItem = CartItem(
        product: testProduct,
        quantity: 2,
      );
    });

    test('should calculate correct total price for cart item', () {
      // Arrange
      const expectedTotal = 59.98; // 29.99 * 2

      // Act
      final actualTotal = testCartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should calculate correct total price for multiple quantities', () {
      // Arrange
      final cartItemWithQuantity5 = CartItem(
        product: testProduct,
        quantity: 5,
      );
      const expectedTotal = 149.95; // 29.99 * 5

      // Act
      final actualTotal = cartItemWithQuantity5.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should create copy with updated quantity', () {
      // Arrange
      const newQuantity = 3;

      // Act
      final updatedCartItem = testCartItem.copyWith(quantity: newQuantity);

      // Assert
      expect(updatedCartItem.quantity, equals(newQuantity));
      expect(updatedCartItem.product, equals(testProduct));
      expect(updatedCartItem.totalPrice, equals(29.99 * 3));
    });

    test('should create copy with updated product', () {
      // Arrange
      final newProduct = const Product(
        id: 2,
        title: 'New Test Product',
        price: 39.99,
        description: 'A new test product',
        category: 'New Test Category',
        image: 'https://test.com/new-image.jpg',
        rating: Rating(rate: 4.8, count: 50),
      );

      // Act
      final updatedCartItem = testCartItem.copyWith(product: newProduct);

      // Assert
      expect(updatedCartItem.product, equals(newProduct));
      expect(updatedCartItem.quantity, equals(2));
      expect(updatedCartItem.totalPrice, equals(39.99 * 2));
    });

    test('should handle zero quantity', () {
      // Arrange
      final cartItemWithZeroQuantity = CartItem(
        product: testProduct,
        quantity: 0,
      );

      // Act
      final totalPrice = cartItemWithZeroQuantity.totalPrice;

      // Assert
      expect(totalPrice, equals(0.0));
    });

    test('should handle negative quantity', () {
      // Arrange
      final cartItemWithNegativeQuantity = CartItem(
        product: testProduct,
        quantity: -1,
      );

      // Act
      final totalPrice = cartItemWithNegativeQuantity.totalPrice;

      // Assert
      expect(totalPrice, equals(-29.99));
    });

    test('should maintain product properties when copying', () {
      // Act
      final copiedCartItem = testCartItem.copyWith();

      // Assert
      expect(copiedCartItem.product.id, equals(testProduct.id));
      expect(copiedCartItem.product.title, equals(testProduct.title));
      expect(copiedCartItem.product.price, equals(testProduct.price));
      expect(copiedCartItem.product.description, equals(testProduct.description));
      expect(copiedCartItem.product.category, equals(testProduct.category));
      expect(copiedCartItem.product.image, equals(testProduct.image));
      expect(copiedCartItem.product.rating.rate, equals(testProduct.rating.rate));
      expect(copiedCartItem.product.rating.count, equals(testProduct.rating.count));
    });
  });
} 
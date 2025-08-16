import 'package:flutter_test/flutter_test.dart';
import 'package:testassignmetapp/features/cart/domain/entities/cart_item.dart';
import 'package:testassignmetapp/features/products/domain/entities/product.dart';

void main() {
  group('Price Calculation Tests', () {
    late Product cheapProduct;
    late Product expensiveProduct;
    late Product freeProduct;

    setUp(() {
      cheapProduct = const Product(
        id: 1,
        title: 'Cheap Product',
        price: 9.99,
        description: 'A cheap product',
        category: 'Cheap',
        image: 'https://test.com/cheap.jpg',
        rating: Rating(rate: 3.5, count: 50),
      );

      expensiveProduct = const Product(
        id: 2,
        title: 'Expensive Product',
        price: 199.99,
        description: 'An expensive product',
        category: 'Expensive',
        image: 'https://test.com/expensive.jpg',
        rating: Rating(rate: 4.8, count: 200),
      );

      freeProduct = const Product(
        id: 3,
        title: 'Free Product',
        price: 0.0,
        description: 'A free product',
        category: 'Free',
        image: 'https://test.com/free.jpg',
        rating: Rating(rate: 4.0, count: 100),
      );
    });

    test('should calculate correct total for single item', () {
      // Arrange
      final cartItem = CartItem(product: cheapProduct, quantity: 1);
      const expectedTotal = 9.99;

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should calculate correct total for multiple items of same product', () {
      // Arrange
      final cartItem = CartItem(product: cheapProduct, quantity: 5);
      const expectedTotal = 49.95; // 9.99 * 5

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should calculate correct total for expensive product', () {
      // Arrange
      final cartItem = CartItem(product: expensiveProduct, quantity: 2);
      const expectedTotal = 399.98; // 199.99 * 2

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should handle free products correctly', () {
      // Arrange
      final cartItem = CartItem(product: freeProduct, quantity: 10);
      const expectedTotal = 0.0; // 0.0 * 10

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should handle zero quantity correctly', () {
      // Arrange
      final cartItem = CartItem(product: expensiveProduct, quantity: 0);
      const expectedTotal = 0.0; // 199.99 * 0

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should handle decimal prices correctly', () {
      // Arrange
      final productWithDecimal = const Product(
        id: 4,
        title: 'Decimal Product',
        price: 15.50,
        description: 'A product with decimal price',
        category: 'Decimal',
        image: 'https://test.com/decimal.jpg',
        rating: Rating(rate: 4.2, count: 75),
      );
      final cartItem = CartItem(product: productWithDecimal, quantity: 3);
      const expectedTotal = 46.50; // 15.50 * 3

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should handle large quantities correctly', () {
      // Arrange
      final cartItem = CartItem(product: cheapProduct, quantity: 1000);
      const expectedTotal = 9990.0; // 9.99 * 1000

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should maintain precision for small amounts', () {
      // Arrange
      final productWithSmallPrice = const Product(
        id: 5,
        title: 'Small Price Product',
        price: 0.01,
        description: 'A product with very small price',
        category: 'Small',
        image: 'https://test.com/small.jpg',
        rating: Rating(rate: 3.0, count: 25),
      );
      final cartItem = CartItem(product: productWithSmallPrice, quantity: 100);
      const expectedTotal = 1.0; // 0.01 * 100

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });

    test('should handle negative prices correctly', () {
      // Arrange
      final productWithNegativePrice = const Product(
        id: 6,
        title: 'Negative Price Product',
        price: -5.00,
        description: 'A product with negative price',
        category: 'Negative',
        image: 'https://test.com/negative.jpg',
        rating: Rating(rate: 2.5, count: 10),
      );
      final cartItem = CartItem(product: productWithNegativePrice, quantity: 2);
      const expectedTotal = -10.0; // -5.00 * 2

      // Act
      final actualTotal = cartItem.totalPrice;

      // Assert
      expect(actualTotal, equals(expectedTotal));
    });
  });
} 
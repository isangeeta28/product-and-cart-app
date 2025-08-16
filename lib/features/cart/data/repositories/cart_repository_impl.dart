import '../../domain/repositories/cart_repository.dart';
import '../../domain/entities/cart_item.dart';
import '../../../../shared/services/storage_service.dart';

class CartRepositoryImpl implements CartRepository {
  final StorageService storageService;

  CartRepositoryImpl({required this.storageService});

  @override
  Future<List<CartItem>> getCartItems() async {
    return await storageService.getCartItems();
  }

  @override
  Future<void> saveCartItems(List<CartItem> items) async {
    await storageService.saveCartItems(items);
  }

  @override
  Future<void> clearCart() async {
    await storageService.clearCart();
  }
} 
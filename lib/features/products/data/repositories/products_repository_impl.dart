import '../../domain/repositories/products_repository.dart';
import '../../domain/entities/product.dart';
import '../../../../shared/services/api_service.dart';
import '../../../../shared/services/storage_service.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ApiService apiService;
  final StorageService storageService;

  ProductsRepositoryImpl({
    required this.apiService,
    required this.storageService,
  });

  @override
  Future<List<Product>> getProducts() async {
    try {
      // Try to get products from API
      final products = await apiService.getProducts();
      
      // Cache the products for offline support
      await _cacheProducts(products);
      
      return products;
    } catch (e) {
      // If API fails, try to get cached products
      final cachedProducts = await _getCachedProducts();
      if (cachedProducts.isNotEmpty) {
        return cachedProducts;
      }
      rethrow;
    }
  }

  Future<void> _cacheProducts(List<Product> products) async {
    // Implementation for caching products
    // This could be extended to use local database or file storage
  }

  Future<List<Product>> _getCachedProducts() async {
    // Implementation for getting cached products
    // This could be extended to use local database or file storage
    return [];
  }
} 
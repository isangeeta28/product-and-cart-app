import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../../features/products/domain/entities/product.dart';

abstract class ApiService {
  Future<List<Product>> getProducts();
}

class ApiServiceImpl implements ApiService {
  final http.Client client;

  ApiServiceImpl({required this.client});

  @override
  Future<List<Product>> getProducts() async {
    try {
      final response = await client.get(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.productsEndpoint}'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Product.fromJson(json)).toList();
      } else {
        throw const ServerFailure('Failed to load products');
      }
    } on http.ClientException {
      throw const NetworkFailure('Network error occurred');
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
} 
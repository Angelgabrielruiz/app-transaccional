import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

abstract class ProductRemoteDatasource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  final http.Client client;
  final String baseUrl;
  final String? Function() getToken;

  ProductRemoteDatasourceImpl({
    required this.client,
    required this.baseUrl,
    required this.getToken,
  });

  Map<String, String> get _headers {
    final token = getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await client.get(
      Uri.parse('$baseUrl/products'),
      headers: _headers,
    );
    if (response.statusCode == 200) {
      final List<dynamic> json = jsonDecode(response.body);
      return json.map((e) => ProductModel.fromJson(e)).toList();
    }
    throw Exception('Error al obtener productos (${response.statusCode})');
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    final response = await client.post(
      Uri.parse('$baseUrl/products'),
      headers: _headers,
      body: jsonEncode(product.toJson()),
    );
    if (response.statusCode == 201) {
      return ProductModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al crear producto (${response.statusCode})');
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    final response = await client.put(
      Uri.parse('$baseUrl/products/${product.id}'),
      headers: _headers,
      body: jsonEncode(product.toJson()),
    );
    if (response.statusCode == 200) {
      return ProductModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al actualizar producto (${response.statusCode})');
  }

  @override
  Future<void> deleteProduct(int id) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/products/$id'),
      headers: _headers,
    );
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar producto (${response.statusCode})');
    }
  }
}

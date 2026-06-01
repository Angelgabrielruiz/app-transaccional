import 'package:flutter/foundation.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/create_product_usecase.dart';
import '../../domain/usecases/update_product_usecase.dart';
import '../../domain/usecases/delete_product_usecase.dart';

class ProductViewModel extends ChangeNotifier {
  final GetProductsUseCase _getProducts;
  final CreateProductUseCase _createProduct;
  final UpdateProductUseCase _updateProduct;
  final DeleteProductUseCase _deleteProduct;

  List<ProductEntity> products = [];
  bool isLoading = false;
  String? errorMessage;

  ProductViewModel({
    required GetProductsUseCase getProducts,
    required CreateProductUseCase createProduct,
    required UpdateProductUseCase updateProduct,
    required DeleteProductUseCase deleteProduct,
  })  : _getProducts = getProducts, // ignore: prefer_initializing_formals
        _createProduct = createProduct, // ignore: prefer_initializing_formals
        _updateProduct = updateProduct, // ignore: prefer_initializing_formals
        _deleteProduct = deleteProduct; // ignore: prefer_initializing_formals

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      products = await _getProducts();
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addProduct(ProductEntity product) async {
    try {
      final created = await _createProduct(product);
      products = [...products, created];
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> editProduct(ProductEntity product) async {
    try {
      final updated = await _updateProduct(product);
      products = products
          .map((p) => p.id == updated.id ? updated : p)
          .toList();
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeProduct(int id) async {
    try {
      await _deleteProduct(id);
      products = products.where((p) => p.id != id).toList();
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}

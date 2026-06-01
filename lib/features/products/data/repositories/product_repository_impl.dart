import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDatasource _datasource;

  ProductRepositoryImpl(this._datasource);

  @override
  Future<List<ProductEntity>> getProducts() => _datasource.getProducts();

  @override
  Future<ProductEntity> createProduct(ProductEntity product) =>
      _datasource.createProduct(ProductModel(
        id: product.id,
        name: product.name,
        price: product.price,
        stock: product.stock,
      ));

  @override
  Future<ProductEntity> updateProduct(ProductEntity product) =>
      _datasource.updateProduct(ProductModel(
        id: product.id,
        name: product.name,
        price: product.price,
        stock: product.stock,
      ));

  @override
  Future<void> deleteProduct(int id) => _datasource.deleteProduct(id);
}

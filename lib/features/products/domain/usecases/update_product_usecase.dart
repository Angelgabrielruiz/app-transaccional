import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository _repository;

  UpdateProductUseCase(this._repository);

  Future<ProductEntity> call(ProductEntity product) =>
      _repository.updateProduct(product);
}

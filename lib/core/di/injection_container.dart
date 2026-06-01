import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../features/products/data/datasources/product_remote_datasource.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/usecases/get_products_usecase.dart';
import '../../features/products/domain/usecases/create_product_usecase.dart';
import '../../features/products/domain/usecases/update_product_usecase.dart';
import '../../features/products/domain/usecases/delete_product_usecase.dart';
import '../../features/products/presentation/viewmodels/product_viewmodel.dart';

class InjectionContainer {
  InjectionContainer._();

  static late AuthViewModel authViewModel;
  static late ProductViewModel productViewModel;

  static void setup() {
    final httpClient = http.Client();

    final authDatasource = AuthRemoteDatasourceImpl(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
    );
    final authRepo = AuthRepositoryImpl(authDatasource);
    authViewModel = AuthViewModel(
      loginUseCase: LoginUseCase(authRepo),
      registerUseCase: RegisterUseCase(authRepo),
    );

    // getToken usa closure para leer el token después del login,
    // sin acoplamiento directo entre módulos.
    final productDatasource = ProductRemoteDatasourceImpl(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      getToken: () => authViewModel.currentUser?.token,
    );
    final productRepo = ProductRepositoryImpl(productDatasource);
    productViewModel = ProductViewModel(
      getProducts: GetProductsUseCase(productRepo),
      createProduct: CreateProductUseCase(productRepo),
      updateProduct: UpdateProductUseCase(productRepo),
      deleteProduct: DeleteProductUseCase(productRepo),
    );
  }
}

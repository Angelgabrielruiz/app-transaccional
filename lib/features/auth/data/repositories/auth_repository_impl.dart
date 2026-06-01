import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _datasource;

  AuthRepositoryImpl(this._datasource);

  @override
  Future<UserEntity> login(String email, String password) =>
      _datasource.login(email, password);

  @override
  Future<UserEntity> register(String name, String email, String password) =>
      _datasource.register(name, email, password);
}

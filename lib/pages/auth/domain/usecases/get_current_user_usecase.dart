import '../../data/repositories/auth_repository_impl.dart';
import '../entities/auth_entity.dart';

class GetCurrentUserUsecase {
  final AuthRepository _repository;

  GetCurrentUserUsecase(this._repository);

  Future<AuthUser> execute() async {
    return await _repository.getCurrentUser();
  }
}
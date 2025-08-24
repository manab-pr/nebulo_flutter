import '../../data/repositories/auth_repository_impl.dart';

class LogoutUserUsecase {
  final AuthRepository _repository;

  LogoutUserUsecase(this._repository);

  Future<void> execute() async {
    return await _repository.logout();
  }
}
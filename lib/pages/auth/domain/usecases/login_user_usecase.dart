import '../../data/repositories/auth_repository_impl.dart';

class LoginUserUsecase {
  final AuthRepository _repository;

  LoginUserUsecase(this._repository);

  Future<void> execute(String phoneNumber) async {
    if (phoneNumber.isEmpty || phoneNumber.length != 10) {
      throw Exception('Please enter a valid 10-digit phone number');
    }

    return await _repository.login(phoneNumber.trim());
  }
}
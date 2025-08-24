import '../../data/repositories/auth_repository_impl.dart';
import '../entities/auth_entity.dart';

class RegisterUserUsecase {
  final AuthRepository _repository;

  RegisterUserUsecase(this._repository);

  Future<AuthUser> execute(String phoneNumber, String name) async {
    if (phoneNumber.isEmpty || phoneNumber.length != 10) {
      throw Exception('Please enter a valid 10-digit phone number');
    }
    
    if (name.isEmpty || name.trim().length < 2) {
      throw Exception('Please enter a valid name');
    }

    return await _repository.register(phoneNumber.trim(), name.trim());
  }
}
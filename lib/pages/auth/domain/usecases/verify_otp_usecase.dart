import '../../data/repositories/auth_repository_impl.dart';
import '../entities/auth_entity.dart';

class VerifyOtpUsecase {
  final AuthRepository _repository;

  VerifyOtpUsecase(this._repository);

  Future<AuthUser> execute(String phoneNumber, String otp) async {
    if (phoneNumber.isEmpty || phoneNumber.length != 10) {
      throw Exception('Invalid phone number');
    }
    
    if (otp.isEmpty || otp.length != 6) {
      throw Exception('Please enter a valid 6-digit OTP');
    }

    return await _repository.verifyOtp(phoneNumber.trim(), otp.trim());
  }
}
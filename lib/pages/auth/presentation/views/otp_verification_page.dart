import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'auth_providers.dart';
import 'auth_state.dart';
import '../../../../commons/constants/colors.dart';
import '../../../../commons/constants/app_constants.dart';
import '../../../../routes/app_router.dart';

class OtpVerificationPage extends ConsumerStatefulWidget {
  final String phoneNumber;
  
  const OtpVerificationPage({
    super.key,
    required this.phoneNumber,
  });

  @override
  ConsumerState<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends ConsumerState<OtpVerificationPage> {
  final _otpController = TextEditingController();
  bool _isLoading = false;
  bool _canResend = true;
  int _resendCountdown = 0;

  @override
  void initState() {
    super.initState();
    _listenToAuthChanges();
    _startResendCountdown();
  }

  void _listenToAuthChanges() {
    ref.listenManual(authViewmodelProvider, (previous, next) {
      if (next is AuthInitial) {
        _setLoading(false);
      } else if (next is AuthLoading) {
        _setLoading(true);
      } else if (next is AuthAuthenticated) {
        _setLoading(false);
        context.go(AppRoutes.deviceList);
      } else if (next is AuthUnauthenticated) {
        _setLoading(false);
      } else if (next is AuthOtpSent) {
        _setLoading(false);
        _startResendCountdown();
        _showSuccessSnackBar('OTP sent successfully');
      } else if (next is AuthError) {
        _setLoading(false);
        _showErrorSnackBar(next.message);
      }
    });
  }

  void _setLoading(bool loading) {
    if (mounted && _isLoading != loading) {
      setState(() {
        _isLoading = loading;
      });
    }
  }

  void _startResendCountdown() {
    setState(() {
      _canResend = false;
      _resendCountdown = 60;
    });

    final timer = Stream.periodic(const Duration(seconds: 1), (i) => i)
        .take(60)
        .listen((i) {
      if (mounted) {
        setState(() {
          _resendCountdown = 60 - i - 1;
        });
      }
    });

    timer.onDone(() {
      if (mounted) {
        setState(() {
          _canResend = true;
          _resendCountdown = 0;
        });
      }
    });
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleVerifyOtp() {
    if (_otpController.text.length != 6) {
      _showErrorSnackBar('Please enter a valid 6-digit OTP');
      return;
    }

    ref.read(authViewmodelProvider.notifier)
        .verifyOtp(widget.phoneNumber, _otpController.text);
  }

  void _handleResendOtp() {
    if (!_canResend) return;
    
    ref.read(authViewmodelProvider.notifier).login(widget.phoneNumber);
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Verify OTP'),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                
                // Header
                _buildHeader(),
                const SizedBox(height: 32),
                
                // OTP input
                _buildOtpField(),
                const SizedBox(height: 24),
                
                // Verify button
                _buildVerifyButton(),
                const SizedBox(height: 16),
                
                // Resend OTP
                _buildResendSection(),
                
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.sms,
            size: 40,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Verify Your Phone',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
            children: [
              const TextSpan(text: 'Enter the 6-digit code sent to\n'),
              TextSpan(
                text: widget.phoneNumber,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOtpField() {
    return PinCodeTextField(
      appContext: context,
      length: 6,
      controller: _otpController,
      keyboardType: TextInputType.number,
      autoFocus: true,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(8),
        fieldHeight: 56,
        fieldWidth: 48,
        activeColor: AppColors.primary,
        inactiveColor: AppColors.border,
        selectedColor: AppColors.primary,
        activeFillColor: AppColors.white,
        inactiveFillColor: AppColors.surfaceLight,
        selectedFillColor: AppColors.white,
      ),
      enableActiveFill: true,
      onCompleted: (code) => _handleVerifyOtp(),
      onChanged: (value) {
        // Clear any existing errors when user types
        ref.read(authViewmodelProvider.notifier).clearError();
      },
    );
  }

  Widget _buildVerifyButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _handleVerifyOtp,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      child: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: AppColors.white,
                strokeWidth: 2,
              ),
            )
          : const Text(
              'Verify OTP',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
    );
  }

  Widget _buildResendSection() {
    return Column(
      children: [
        Text(
          "Didn't receive the code?",
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 8),
        if (_canResend)
          TextButton(
            onPressed: _isLoading ? null : _handleResendOtp,
            child: const Text(
              'Resend OTP',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          )
        else
          Text(
            'Resend OTP in $_resendCountdown seconds',
            style: TextStyle(
              color: AppColors.textTertiary,
              fontSize: 14,
            ),
          ),
      ],
    );
  }
}
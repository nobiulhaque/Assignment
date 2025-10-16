import 'dart:async';
import 'package:eduline_app/core/theme/app_colors.dart';
import 'package:eduline_app/core/widgets/back_button.dart';
import 'package:eduline_app/core/widgets/custom_success_dialog.dart';
import 'package:eduline_app/core/widgets/otp_inputfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<TextEditingController> controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(4, (index) => FocusNode());

  Timer? _timer;
  int _remainingSeconds = 59;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _remainingSeconds = 59;
      _canResend = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  void _resendCode() {
    if (!_canResend) return;
    _startTimer();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Verification code resent!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: CBackButton(),
              ),
              const SizedBox(height: 20),

              // Title
              Center(
                child: Text(
                  'Verify Code',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Subtitle
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                    children: [
                      const TextSpan(
                        text: 'Please enter the code we just sent to\nemail ',
                      ),
                      TextSpan(
                        text: 'pristia@gmail.com',
                        style: TextStyle(
                          color: AppColors.primaryLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Code Input Fields
              CodeInputField(
                controllers: controllers,
                onCodeComplete: () {
                  print("✅ Code complete triggered");
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return CustomSuccessDialog(
                        imagePath: 'assets/img/img5.png',
                        title: 'Success',
                        message:
                            'Your password is succesfully created',
                        onPressed: () {
                          Navigator.pop(context);
                          Get.toNamed('/login');
                        },
                      );
                    },
                  );
                },
              ),

              const Spacer(),

              // Resend Code Timer / Button
              Center(
                child: _canResend
                    ? GestureDetector(
                        onTap: _resendCode,
                        child: Text(
                          "Resend Code",
                          style: TextStyle(
                            color: AppColors.primaryLight,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    : Text(
                        "Resend code in 00:${_remainingSeconds.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

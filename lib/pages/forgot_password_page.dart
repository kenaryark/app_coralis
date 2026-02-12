import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/api_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final otp = TextEditingController();

  bool otpSent = false;
  bool isLoading = false;

  bool isPasswordHidden = true;
  bool isConfirmHidden = true;

  bool get isEmailValid => email.text.isNotEmpty;

  bool get isResetValid =>
      otp.text.isNotEmpty &&
          password.text.isNotEmpty &&
          confirmPassword.text.isNotEmpty &&
          password.text == confirmPassword.text;

  @override
  void initState() {
    super.initState();
    email.addListener(_update);
    password.addListener(_update);
    confirmPassword.addListener(_update);
    otp.addListener(_update);
  }

  void _update() {
    setState(() {});
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    otp.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (!otpSent) ...[
              TextField(
                controller: email,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),
            ],

            if (otpSent) ...[
              TextField(
                controller: otp,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: const InputDecoration(
                  labelText: "OTP",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: password,
                obscureText: isPasswordHidden,
                decoration: InputDecoration(
                  labelText: "New Password",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(isPasswordHidden
                        ? Icons.visibility_off
                        : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        isPasswordHidden = !isPasswordHidden;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: confirmPassword,
                obscureText: isConfirmHidden,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(isConfirmHidden
                        ? Icons.visibility_off
                        : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        isConfirmHidden = !isConfirmHidden;
                      });
                    },
                  ),
                ),
              ),

              if (password.text.isNotEmpty &&
                  confirmPassword.text.isNotEmpty &&
                  password.text != confirmPassword.text)
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text(
                    "Password incorrect",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
            ],

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : (!otpSent && isEmailValid) ||
                    (otpSent && isResetValid)
                    ? () async {
                  setState(() => isLoading = true);

                  if (!otpSent) {
                    final res =
                    await ApiService.forgotPassword(
                        email.text);

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                            res['data'] ??
                                res['message'] ??
                                "Response"),
                      ),
                    );

                    if (res['data'] != null) {
                      setState(() {
                        otpSent = true;
                      });
                    }
                  } else {
                    final res =
                    await ApiService.resetPassword(
                      password.text,
                      confirmPassword.text,
                      otp.text,
                    );

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                            res['data'] ??
                                res['message'] ??
                                "Response"),
                      ),
                    );

                    if (res['data'] != null) {
                      Navigator.pop(context);
                    }
                  }

                  setState(() => isLoading = false);
                }
                    : null,
                child: isLoading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : Text(otpSent
                    ? "Reset Password"
                    : "Send OTP"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

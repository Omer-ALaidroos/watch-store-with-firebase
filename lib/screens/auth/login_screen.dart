import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';
import 'package:watchstore/core/widgets/custom_text_field.dart';
import 'package:watchstore/core/widgets/primay_button_widget.dart';
import 'package:watchstore/screens/auth/register_screen.dart';
import 'package:watchstore/screens/auth/service/auth_service.dart';
import 'package:watchstore/screens/main_screen/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    email = TextEditingController();
    password = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                SizedBox(
                  width: 335,
                  child: Text(
                    "Login To Your Account",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 335,
                  child: Text(
                    "it's great to see you again",
                    style: AppStyles.grey12MediumStyle,
                  ),
                ),
                const SizedBox(height: 32),
                Text("Email", style: AppStyles.black16w500Style),
                const SizedBox(height: 8),
                CustomTextField(
                  controller: email,
                  hintText: "Enter Your Email",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your Email";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text("Password", style: AppStyles.black16w500Style),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: "Enter Your Password",
                  controller: password,
                  suffixIcon: Icon(
                    Icons.remove_red_eye,
                    color: AppColors.greyColor,
                    size: 20,
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your Password";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 8 characters";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 55),
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : PrimayButtonWidget(
                        buttonText: "Sign in",
                        onPress: () async {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              _isLoading = true;
                            });
                            try {
                              await _authService.loginUser(
                                email: email.text.trim(),
                                password: password.text,
                              );

                              if (mounted) {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => const MainScreen(),
                                  ),
                                );
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Email or password is incorrect")),
                                );
                              }
                            } finally {
                              if (mounted) {
                                setState(() {
                                  _isLoading = false;
                                });
                              }
                            }
                          }
                        },
                      ),
                const Spacer(),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: AppStyles.black16w500Style.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                        children: [
                          TextSpan(
                            text: "Join",
                            style: AppStyles.black15BoldStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

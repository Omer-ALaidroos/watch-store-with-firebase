
import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';
import 'package:watchstore/core/widgets/custom_text_field.dart';
import 'package:watchstore/core/widgets/primay_button_widget.dart';
import 'package:watchstore/screens/auth/login_screen.dart';
import 'package:watchstore/screens/main_screen/main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController fullname;
  late TextEditingController username;
  late TextEditingController password;
  late TextEditingController confirmPassword;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    username = TextEditingController();
    password = TextEditingController();
    fullname = TextEditingController();
    confirmPassword = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 28),
                  SizedBox(
                    width: 335,
                    child: Text(
                      "Create an account",
                      style: AppStyles.primaryHeadLinesStyle,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 335,
                    child: Text(
                      "Let’s create your account.",
                      style: AppStyles.grey12MediumStyle,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text("Full Name", style: AppStyles.black16w500Style),
                  const SizedBox(height: 5),
                  CustomTextField(
                    width: 300,
                    controller: fullname,
                    hintText: "Enter Your Full Name",
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter Your Full Name";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height:5),
                  Text("Phone", style: AppStyles.black16w500Style),
                  const SizedBox(height: 5),
                  CustomTextField(
                    width: 300,
                    controller: username,
                    hintText: "Enter Your Phone Number",
                    validator: (value) {
                      if (value!.isEmpty || value.length < 9 ) {
                        return "Enter Your Phone Number";
                      }
                      return null;
                    },
                  ),
                   const SizedBox(height:5),
                  Text("Address", style: AppStyles.black16w500Style),
                  const SizedBox(height: 5),
                  CustomTextField(
                    width: 300,
                    controller: username,
                    hintText: "Enter Your Address",
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter Your Address";
                      }
                      return null;
                    },
                  ),
                   const SizedBox(height:5),
                  Text("Email", style: AppStyles.black16w500Style),
                  const SizedBox(height: 5),
                  CustomTextField(
                    width: 300,
                    controller: username,
                    hintText: "Enter Your Email",
                    validator: (value) {
                      if (value!.isEmpty || !value.contains("@") 
                      || !value.contains(".")) {
                        return "Enter Your Email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 5),
                  Text("Password", style: AppStyles.black16w500Style),
                  const SizedBox(height: 5),
                  CustomTextField(
                    width: 300,
                    hintText: "Enter Your Password",
                    isPassword: true,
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
                  const SizedBox(height: 5),
                  Text("Confirm Password", style: AppStyles.black16w500Style),
                  const SizedBox(height: 5),
                  CustomTextField(
                    width: 300,
                    hintText: "Confirm Your Password",
                    isPassword: true,
                    controller: confirmPassword,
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
                  const SizedBox(height: 20),
                  PrimayButtonWidget(
                    buttonText: "Create Account",
                    onPress: () {
                         //if (formKey.currentState!.validate()) {
                         Navigator.of(context).push(
                           MaterialPageRoute(
                             builder: (context) => const MainScreen(),
                           ),
                         );
                       }
                    //},
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Do you have account? ",
                          style: AppStyles.black16w500Style
                              .copyWith(color: AppColors.secondaryColor),
                          children: [
                            TextSpan(
                                text: "Login", style: AppStyles.black15BoldStyle)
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
      ),
    );
  }
}

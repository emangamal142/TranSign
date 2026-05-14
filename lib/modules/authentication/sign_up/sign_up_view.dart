import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../core/routes/page_route_name.dart';
import '../../../core/theme/color_pallete.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text_from_field.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  Future<void> _handleSignUp() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      Navigator.pushNamedAndRemoveUntil(
        context,
        PageRouteName.layoutView,
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Sign up failed: ${e.toString()}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(centerTitle: true, title: Text("Register")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 16),
            CustomTextFromField(
              controller: _nameController,
              hintText: "Enter Your Name",
              prefixIcon: Assets.icons.user.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 16),
            CustomTextFromField(
              controller: _emailController,
              hintText: "Enter Your Email",
              prefixIcon: Assets.icons.sms.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 16),
            CustomTextFromField(
              controller: _passwordController,
              isPassword: true,
              hintText: "Enter your password",
              prefixIcon: Assets.icons.lock.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 16),
            CustomTextFromField(
              controller: _confirmPasswordController,
              isPassword: true,
              hintText: "Confirm your password",
              prefixIcon: Assets.icons.lock.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 16),
            CustomTextFromField(
              controller: _phoneController,
              hintText: "Phone Number",
              prefixIcon: Assets.icons.phone.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 20),
            CustomElevatedButton(
              bottonText: "Create Account",
              onPressed: _handleSignUp,
            ),
            SizedBox(height: 16),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Already have an account? ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorPallete.bordarColor,
                    ),
                  ),
                  WidgetSpan(
                    child: Bounceable(
                      onTap: () {
                        Navigator.pushNamed(context, PageRouteName.singIn);
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: ColorPallete.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
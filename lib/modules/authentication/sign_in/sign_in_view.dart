import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import '../../../core/gen/assets.gen.dart';
import '../../../core/routes/page_route_name.dart';
import '../../../core/theme/color_pallete.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text_from_field.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 67),
            Text(
              "Welcome Back",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),
            Text(
              "sign in continue learning",
              style: TextStyle(
                color: Color(0xff878585),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 13),
            CustomElevatedButton(
              backgroundColor: ColorPallete.bacgroundTextfelid,
              onPressed: () {},
              customChild: Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.google.image(color: Colors.black),
                  Text(
                    "Continue With Google",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: ColorPallete.bordarColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            CustomElevatedButton(
              backgroundColor: ColorPallete.bacgroundTextfelid,
              onPressed: () {},
              customChild: Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.facebook, color: Colors.black, size: 28),
                  Text(
                    "Continue With Facabook",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: ColorPallete.bordarColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    indent: 40,
                    endIndent: 40,
                    color: ColorPallete.primaryColor,
                  ),
                ),
                Text(
                  "OR",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: ColorPallete.primaryColor,
                  ),
                ),
                Expanded(
                  child: Divider(
                    indent: 40,
                    endIndent: 40,
                    color: ColorPallete.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              "Email",
              style: TextStyle(color: Colors.black, fontSize: 25),
            ),
            SizedBox(height: 10),
            CustomTextFromField(
              controller: _emailController,
              hintText: "Email",
              prefixIcon: Assets.icons.sms.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 16),
            Text(
              "Password",
              style: TextStyle(color: Colors.black, fontSize: 25),
            ),
            SizedBox(height: 10),
            CustomTextFromField(
              controller: _passwordController,
              isPassword: true,
              hintText: "Enter your password",
              prefixIcon: Assets.icons.lock.image(color: Color(0xFF656161)),
            ),
            SizedBox(height: 16),
            Bounceable(
              onTap: () {
                Navigator.pushNamed(context, PageRouteName.forgetPassword);
              },
              child: Text(
                "Forget Password?",
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: ColorPallete.primaryColor,
                ),
              ),
            ),
            SizedBox(height: 30),
            CustomElevatedButton(
              bottonText: "Login",
              onPressed: () async {
                try {
                  await FirebaseAuth.instance.signInWithEmailAndPassword(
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
                    SnackBar(content: Text("Login failed: ${e.toString()}")),
                  );
                }
              },
            ),
            SizedBox(height: 24),
            Spacer(),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Don't Have Account ? ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorPallete.bordarColor,
                    ),
                  ),
                  WidgetSpan(
                    child: Bounceable(
                      onTap: () {
                        Navigator.pushNamed(context, PageRouteName.singUp);
                      },
                      child: Text(
                        "Create One",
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
import 'package:flutter/material.dart';
import 'package:transign/core/widgets/custom_elevated_button.dart';

import '../../../core/gen/assets.gen.dart';
import '../../../core/widgets/custom_text_from_field.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Forget Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Assets.images.forgetPassword.image(),
            const SizedBox(height: 16),
            CustomTextFromField(
              controller: _emailController,
              hintText: "Email",
              prefixIcon: Assets.icons.sms.image(color: Color(0xFF656161)),
            ),
            const SizedBox(height: 16),
            CustomElevatedButton(
              bottonText: "Verify Email",
              // onPressed: _handleResetPassword,
            ),
          ],
        ),
      ),
    );
  }
}
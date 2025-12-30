import 'package:flutter/material.dart';
import 'package:netflixapp/controller/auth_controller.dart';
import 'package:netflixapp/view/screen/bottombar_screen.dart';
import 'package:netflixapp/view/widget/app_text.dart';

import 'package:netflixapp/view/widget/custom_textfiled.dart';

import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formkey = GlobalKey<FormState>();
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Consumer<AuthController>(
          builder: (context, value, child) => Form(
            key: formkey,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(
                    name: 'Login',
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontsize: 35,
                  ),
                  SizedBox(height: 20),

                  CustomTextfield(
                    controller: emailcontroller,
                    hintText: "Enter email",
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  CustomTextfield(
                    controller: passwordcontroller,
                    hintText: "Enter password",
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: value.isLoading
                        ? null
                        : () async {
                            if (formkey.currentState!.validate()) {
                              final user = await value.login(
                                emailcontroller.text,
                                passwordcontroller.text,
                              );

                              if (user != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: AppText(
                                      name: 'User ID: ${user.id}',
                                    ),
                                  ),
                                );

                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const BottombabrScreen(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: AppText(
                                      name: 'Registration failed',
                                    ),
                                  ),
                                );
                              }
                            } else {}
                          },
                    child: value.isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.black,
                            ),
                          )
                        : const AppText(
                            name: 'Submit',
                            fontsize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

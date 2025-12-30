import 'package:flutter/material.dart';
import 'package:netflixapp/controller/auth_controller.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/custom_textfiled.dart';
import 'package:provider/provider.dart';

import 'bottombar_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formkey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Consumer<AuthController>(
            builder: (context, value, child) => Form(
              key: _formkey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppText(
                    name: 'Register',
                    fontsize: 28,
                    color: Colors.redAccent,
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 20),
                  CustomTextfield(
                    controller: nameController,
                    hintText: "Enter name",
                    validator: (value) => value!.isEmpty ? 'Enter name' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfield(
                    controller: emailController,
                    hintText: "Enter email",
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) => value!.isEmpty ? 'Enter email' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfield(
                    controller: phoneController,
                    hintText: "Enter phone",
                    keyboardType: TextInputType.phone,
                    validator: (value) => value!.isEmpty ? 'Enter phone' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfield(
                    controller: passwordController,
                    hintText: "Enter password",
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: value.isLoading
                        ? null
                        : () async {
                            if (_formkey.currentState!.validate()) {
                              final user = await value.register(
                                nameController.text.trim(),
                                emailController.text.trim(),
                                phoneController.text.trim(),
                                passwordController.text.trim(),
                              );

                              if (user != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: AppText(
                                      name: 'Registered ID: ${user.id}',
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
                            }
                          },
                    child: value.isLoading
                        ? const CircularProgressIndicator(color: Colors.black)
                        : const AppText(name: 'Submit'),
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

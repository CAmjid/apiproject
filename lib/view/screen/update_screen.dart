import 'package:flutter/material.dart';
import 'package:netflixapp/controller/auth_controller.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/custom_textfiled.dart';
import 'package:provider/provider.dart';

class UpdateScreen extends StatefulWidget {
  final String id;
  final String name;
  final String email;

  const UpdateScreen({
    super.key,
    required this.id,
    required this.name,
    required this.email,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<AuthController>(
          builder: (context, value, child) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  CustomTextfield(controller: nameController, hintText: 'Name'),
                  const SizedBox(height: 15),
                  CustomTextfield(
                    controller: emailController,
                    hintText: 'Email',
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: value.isLoading
                        ? null
                        : () async {
                            final user = await value.update(
                              widget.id,
                              nameController.text,
                              emailController.text,
                            );
                            if (user != null) {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: AppText(
                                    name: 'Profile updated successfully',
                                  ),
                                ),
                              );
                            }
                          },
                    child: value.isLoading
                        ? const CircularProgressIndicator()
                        : const AppText(name: 'Update'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

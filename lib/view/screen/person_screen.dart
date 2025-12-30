import 'package:flutter/material.dart';
import 'package:netflixapp/controller/auth_controller.dart';
import 'package:netflixapp/view/screen/login_screen.dart';
import 'package:netflixapp/view/screen/update_screen.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/person_list.dart';

import 'package:provider/provider.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key});

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final prox = Provider.of<AuthController>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: AppText(name: 'My Profile', color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () async {
              await prox.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Consumer<AuthController>(
          builder: (context, value, child) {
            return Column(
              children: [
                PersonList(
                  title: value.name ?? 'Not available',
                  controller: nameController,
                  icon: Icons.person,
                ),
                const SizedBox(height: 15),
                PersonList(
                  title: value.email ?? 'Not available',
                  controller: emailController,
                  icon: Icons.email,
                ),
                const SizedBox(height: 15),
                PersonList(
                  title: value.phone ?? 'Not available',
                  controller: phoneController,
                  icon: Icons.phone,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  height: 50,
                  width: 180,

                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.red),
                    ),
                    onPressed: () {
                      if (value.id == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: AppText(name: 'User not found'),
                          ),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => UpdateScreen(
                            id: value.id!,
                            name: value.name ?? '',
                            email: value.email ?? '',
                          ),
                        ),
                      );
                    },
                    child: const AppText(
                      name: 'Edit Profile',
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

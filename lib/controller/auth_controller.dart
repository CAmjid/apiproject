import 'package:flutter/material.dart';
import 'package:netflixapp/model/user_model.dart';
import 'package:netflixapp/service/auth_service.dart';

import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends ChangeNotifier {
  final AuthService authService = AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? id;
  String? name;
  String? email;
  String? phone;

  Future<UserModel?> register(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await authService.registerData(name, email, phone, password);

      if (user != null) {
        final pref = await SharedPreferences.getInstance();
        await pref.setBool('isloggedin', true);
        await pref.setString('id', user.id ?? '');
        await pref.setString('name', name);
        await pref.setString('email', email);
        await pref.setString('phone', phone);

        id = user.id;
        this.name = name;
        this.email = email;
        this.phone = phone;
      }

      return user;
    } catch (e) {
      print('Register error in controller: $e');
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<UserModel?> login(String emailInput, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await authService.loginData(emailInput, password);

      if (user != null) {
        final pref = await SharedPreferences.getInstance();
        await pref.setBool('isloggedin', true);
        await pref.setString('id', user.id ?? '');
        await pref.setString('name', user.name ?? '');
        await pref.setString('email', user.email ?? '');
        await pref.setString('phone', user.phone?.toString() ?? '');

        id = user.id;
        name = user.name;
        email = user.email;
        phone = user.phone?.toString();
      }

      return user;
    } catch (e) {
      print('Login error: $e');
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadData() async {
    final pref = await SharedPreferences.getInstance();
    id = pref.getString('id');
    name = pref.getString('name');
    email = pref.getString('email');
    phone = pref.getString('phone');
    notifyListeners();
  }

  Future<UserModel?> update(String id, String name, String email) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await authService.updateData(id, name, email);

      if (user != null) {
        this.name = user.name;
        this.email = user.email;

        final pref = await SharedPreferences.getInstance();
        await pref.setString('name', user.name ?? '');
        await pref.setString('email', user.email ?? '');
      }

      return user;
    } catch (e) {
      print('Update error: $e');
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();
    await pref.clear();
    notifyListeners();
  }
}

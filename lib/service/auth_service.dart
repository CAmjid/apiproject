import 'package:dio/dio.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/model/user_model.dart';

class AuthService {
  final Dio dio = Dio();

  Future<UserModel?> registerData(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    final url = '${ApiConstants.logurl}/users';
    final data = {
      "name": name,
      "email": email,
      "phone": int.tryParse(phone) ?? 0,
      "password": password,
    };
    print("POST $url -> $data");

    try {
      final res = await dio.post(
        url,
        data: data,
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        print("Register success: ${res.data}");
        return UserModel.fromJson(res.data);
      }

      print('Unexpected status code: ${res.statusCode}');
      return null;
    } catch (e) {
      print('Register error in service: $e');

      return null;
    }
  }

  Future<UserModel?> loginData(String email, String password) async {
    final url = '${ApiConstants.logurl}/users?email=$email&password=$password';

    try {
      final res = await dio.get(
        url,
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      if (res.statusCode == 200 && res.data != null && res.data.isNotEmpty) {
        return UserModel.fromJson(res.data[0]);
      }
      return null;
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  Future<UserModel?> updateData(String id, String name, String email) async {
    final url = '${ApiConstants.logurl}/users/$id';

    try {
      final res = await dio.patch(
        url,
        data: {"name": name, "email": email},
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      if (res.statusCode == 200) {
        return UserModel.fromJson(res.data);
      }

      print('Update failed: status code ${res.statusCode}');
      return null;
    } catch (e, s) {
      print('Update error: $e');
      print(s);
      return null;
    }
  }
}

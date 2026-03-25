import 'package:emart_stucture/core/service/api_service.dart';
import 'package:emart_stucture/features/auth/models/user_model.dart';
import 'package:emart_stucture/features/auth/services/auth_service.dart';

class AuthServiceImp extends AuthService {
 late final ApiService? apiService;
  AuthServiceImp(super.client);
  @override
  Future<UserModel> login(String email, String password) async{
   try {
      final response = await apiService?.login({
        "email": email,
        "password": password,
      });

      return UserModel.fromJson(response.data["data"]);
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<UserModel> getProfile()async {
    try {
      final response = await client.dio.get("/user/profile");
      return UserModel.fromJson(response.data["data"]);
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<UserModel> register(String email, String password) async {
    try {
      final response = await client.dio.post(
        "/auth/register",
        data: {"email": email, "password": password},
      );

      return UserModel.fromJson(response.data["data"]);
    } catch (e) {
      rethrow;
    }
  }

  

}
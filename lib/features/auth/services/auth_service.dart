import '../../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class AuthService {
  final ApiClient client;

  AuthService(this.client);

  Future<UserModel> login(String email, String password);

  Future<UserModel> register(String email, String password);

  Future<UserModel> getProfile();
}

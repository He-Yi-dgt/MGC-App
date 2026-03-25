import 'package:emart_stucture/features/auth/services/auth_service_imp.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthServiceImp service;

  AuthViewModel(this.service);

  bool isLoading = false;
  UserModel? user;
  String? error;

  Future<void> login(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      user = await service.login(email, password);
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

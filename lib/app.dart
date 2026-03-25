import 'package:emart_stucture/core/network/api_client.dart';
import 'package:emart_stucture/core/storage/local_storage.dart';
import 'package:emart_stucture/features/auth/services/auth_service_imp.dart';
import 'package:emart_stucture/features/auth/viewmodels/auth_viewmodel.dart';
import 'package:emart_stucture/features/home/location_sores.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = LocalStorage();
    final client = ApiClient(storage);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(AuthServiceImp(client)),
        ),
      ],
      child:  MaterialApp(
        home: CallPhone(),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'app.dart';
import 'core/config/env.dart';

void main() {
  EnvConfig.env = Environment.prod;
  runApp(const MyApp());
}

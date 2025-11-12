import 'package:flutter/material.dart';

class ApiService extends ChangeNotifier {
  ApiService._internal();
  static ApiService? _instance;
  static ApiService get instance {
    _instance ??= ApiService._internal();
    return _instance!;
  }
  
}

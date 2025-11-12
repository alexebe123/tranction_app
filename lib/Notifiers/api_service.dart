import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tranction_app/model/account_model.dart';

class ApiService extends ChangeNotifier {
  late final SupabaseClient supabase;
  ApiService._internal() {
    supabase = Supabase.instance.client;
  }
  static ApiService? _instance;
  static ApiService get instance {
    _instance ??= ApiService._internal();
    return _instance!;
  }

  List<AccountModel> accounts = [];

  Future<List<AccountModel>> getAccounts() async {
    final response = await supabase.from('Account').select();
    // لا حاجة لاستعمال execute أو response.error
    // إذا فشل الطلب سيُرمى استثناء تلقائياً
    // تأكد أن النتيجة من نوع List
    final data = response as List<dynamic>;
    accounts = data
        .map((e) => AccountModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return accounts;
  }
}

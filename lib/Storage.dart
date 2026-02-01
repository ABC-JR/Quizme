import 'package:interatice_quiz/storage/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Storage {
  static final Storage _instance = Storage._internal();
  factory Storage() => _instance;

  Storage._internal();

  late SharedPref storage;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    storage = SharedPref(sharedPreferences: prefs);
  
  }
  
}

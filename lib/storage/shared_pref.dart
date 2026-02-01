import 'dart:convert';

import 'package:interatice_quiz/model/test.dart';
import 'package:interatice_quiz/storage/local_storage.dart';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPref implements Local_Storage {
  String name_of_quizes = "quizallname";
  String questions_of_quizes = "questionofquiz";
  String quiz_score = "quiz_score";

  final SharedPreferences sharedPreferences;
  SharedPref({required this.sharedPreferences});

  @override
  Future<void> clear() async {
    await sharedPreferences.clear();
  }

  @override
  bool? getBool(String key) {
    return sharedPreferences.getBool(key);
  }

  @override
  String? getString(String key) {
    return sharedPreferences.getString(key);
  }

  @override
  List<String>? getStringList(String key) {
    return sharedPreferences.getStringList(key);
  }

  @override
  Future<void> remove(String key) async {
    await sharedPreferences.remove(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    await sharedPreferences.setBool(key, value);
  }

  @override
  Future<void> setString(String key, String value) async {
    await sharedPreferences.setString(key, value);
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    await sharedPreferences.setStringList(key, value);
  }

  Future<void> addQuizScore(String name, String score) async {
    final List<String> oldlist = getStringList("${name}_quiz_score") ?? [];
    oldlist.add(score);
    await setStringList("${name}_quiz_score", oldlist);
  }

 
  Future<List<String>> getQuizScore(String name) async{
     return getStringList("${name}_quiz_score") ?? [];
  }


 Future<void> addName_Quiz(String name) async {
    final List<String> oldlist = getStringList(name_of_quizes) ?? [];
    oldlist.add(name);
    await setStringList(name_of_quizes, oldlist);
  }

  Future<List<String>> get_Name_quiz() async {
    return getStringList(name_of_quizes) ?? [];
  }



  Future<void> addTest(List<Test> list, String name) async {
    final encodedlist = list.map((test) => jsonEncode(test.toJson())).toList();
    await setStringList("${questions_of_quizes}+${name}", encodedlist);
  }

  Future<List<Test>> getTest(String name) async {
    final List<String>? decodedlist = getStringList(
      "${questions_of_quizes}+${name}",
    );
    if (decodedlist == null) return [];

    return decodedlist.map((e) => Test.fromJson(jsonDecode(e))).toList();
  }
}

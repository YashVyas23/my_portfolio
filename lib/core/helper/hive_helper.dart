// import 'package:hive_flutter/hive_flutter.dart';
//
// class HiveHelper {
//   static late Box hive;
//   static const token = "token";
//   static const firstTime = "first_time";
//   static const fcmToken = "fcmToken";
//   static const consonantsIndex = "consonantsIndex";
//   static const numbersIndex = "numbersIndex";
//   static const alphabetsIndex = "alphabetsIndex";
//
//   static Future<void> init() async {
//     await Hive.initFlutter();
//     hive = await Hive.openBox('converse');
//   }
//
//   static bool? get getFirstTime => hive.get(firstTime);
//   static String? get getToken => hive.get(token);
//   static String? get getFcmToken => hive.get(fcmToken);
//   static int? get getConsonantsIndex => hive.get(consonantsIndex);
//   static int? get getNumberIndex => hive.get(numbersIndex);
//   static int? get getAlphabetIndex => hive.get(alphabetsIndex);
//
//   static Future<void> setFirstTimeState(bool? val) async => await hive.put(firstTime, val);
//   static Future<void> setToken(String? val) async => await hive.put(token, val);
//   static Future<void> setConsonantsIndex(int? val) async => await hive.put(consonantsIndex, val);
//   static Future<void> setNumberIndex(int? val) async => await hive.put(numbersIndex, val);
//   static Future<void> setAlphabetIndex(int? val) async => await hive.put(alphabetsIndex, val);
//   static Future<void> setFcmToken(String? val) async => await hive.put(fcmToken, val);
//
//   static Future<void> clearHive() async => await hive.clear();
// }

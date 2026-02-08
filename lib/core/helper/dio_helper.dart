// import 'dart:convert';
// import 'package:dio/dio.dart' as diox;
// import 'package:logger/web.dart';
//
// import '../../export.dart';
// import 'hive_helper.dart';
//
// final logger = Logger();
//
// class DioApiHelper {
//   late Map<String, dynamic> header;
//   final diox.Dio dio = diox.Dio();
//
//   DioApiHelper({bool? isTokeNeeded}) {
//     header = isTokeNeeded == false ? {'Content-Type': 'application/json', 'Accept': 'application/json'} : {'Authorization': 'Bearer ${HiveHelper.getToken}', 'Content-Type': 'application/json', 'Accept': 'application/json'};
//   }
//
//   Future<dynamic> post({required String url, required Map<String, dynamic> body}) async {
//     try {
//       diox.Response response = await dio.post(Apis.baseUrl + url, options: diox.Options(headers: header), data: body);
//       Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//       Loader.closeLoader();
//       return response.data;
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       Get.log("StatusCode : ${e.response?.statusCode} \nApi : ${e.requestOptions.uri} \nBody : ${e.requestOptions.data} \nResponse : ${e.response?.data}");
//       print(e.response?.data);
//       if (e.response?.data['message'] != null) {
//         if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
//           showToast(e.response?.data['message'].toString() ?? 'Something went to wrong');
//         } else if (e.response?.statusCode == 401) {
//         } else {
//           showToast('Something went to wrong');
//         }
//       } else {
//         Get.log(e.toString());
//       }
//       rethrow;
//     }
//   }
//
//   Future<dynamic> put({required String url, required Map<String, dynamic> body}) async {
//     try {
//       diox.Response response = await dio.put(Apis.baseUrl + url, options: diox.Options(headers: header), data: body);
//       Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//       if (response.data["success"] == true) {
//         Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//         Loader.closeLoader();
//         return response.data;
//       } else {
//         Loader.closeLoader();
//         Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${response.data}");
//         if (response.data['message'] != null) {
//           showToast(response.data['message'].toString());
//         } else {
//           Get.log(response.data);
//         }
//       }
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       Get.log("StatusCode : ${e.response?.statusCode} \nApi : ${e.requestOptions.uri} \nBody : ${e.requestOptions.data} \nResponse : ${e.response?.data}");
//       if (e.response?.data['message'] != null) {
//         if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
//           showToast(e.response?.data['message'].toString() ?? 'Something went to wrong');
//         } else if (e.response?.statusCode == 401) {
//           HiveHelper.clearHive();
//           Get.offAllNamed(Routes.loginOptionScreen);
//         } else {
//           showToast('Something went to wrong');
//         }
//       } else {
//         logger.e(e);
//       }
//       rethrow;
//     }
//     return null;
//   }
//
//   Future<dynamic> delete({required String url, Map<String, dynamic>? body}) async {
//     try {
//       diox.Response response = await dio.delete(Apis.baseUrl + url, options: diox.Options(headers: header), data: body);
//       Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//       if (response.data["success"] == true) {
//         Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//         Loader.closeLoader();
//         return response.data;
//       } else {
//         Loader.closeLoader();
//         logger.e("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${response.data}");
//         if (response.data['message'] != null) {
//           showToast(response.data['message'].toString());
//         } else {
//           logger.e(response.data);
//         }
//       }
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       logger.e("StatusCode : ${e.response?.statusCode} \nApi : ${e.requestOptions.uri} \nBody : ${e.requestOptions.data} \nResponse : ${e.response?.data}");
//       if (e.response?.data['message'] != null) {
//         if (e.response?.statusCode == 400) {
//           showToast(e.response?.data['message'].toString() ?? 'Something went to wrong');
//         } else if (e.response?.statusCode == 401) {
//           HiveHelper.clearHive();
//           Get.offAllNamed(Routes.loginOptionScreen);
//         } else {
//           showToast('Something went to wrong');
//         }
//       } else {
//         logger.e(e);
//       }
//       rethrow;
//     }
//     return null;
//   }
//
//   Future<dynamic> get({required String url, bool? showErrorToast = true, Map<String, dynamic>? body, bool? addBaseUrl = true}) async {
//     try {
//       diox.Response response = await dio.get('${addBaseUrl == true ? Apis.baseUrl : ""}$url', data: body, options: diox.Options(headers: header));
//       Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)} \nHeader : ${jsonEncode(response.requestOptions.headers)}");
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Loader.closeLoader();
//         return response.data;
//       } else {
//         if (showErrorToast == true) {
//           showToast(response.data['message']);
//         }
//         logger.e(response.data);
//       }
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       Get.log("StatusCode : ${e.response?.statusCode} \nApi : ${e.response?.requestOptions.uri} \nBody : ${e.response?.requestOptions.data} \nResponse : ${jsonEncode(e.response?.data)} \nHeader : ${jsonEncode(e.response?.requestOptions.headers)}");
//
//       if (e.response?.data['message'] != null && e.response?.data['message'].runtimeType == String) {
//         if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
//           if (showErrorToast == true) {
//             showToast(e.response?.data['message'].toString() ?? 'Something went to wrong');
//           }
//         } else if (e.response?.statusCode == 401) {
//           HiveHelper.clearHive();
//           Get.offAllNamed(Routes.loginOptionScreen);
//         } else {
//           if (showErrorToast == true) {
//             showToast('Something went to wrong');
//           }
//         }
//       } else {
//         logger.e(e);
//       }
//
//       rethrow;
//     }
//     return null;
//   }
//
//   Future<Map<String, dynamic>?> multipartPost({required diox.FormData data, required String url}) async {
//     try {
//       diox.Response response = await dio.request('${Apis.baseUrl}$url', options: diox.Options(method: 'POST'), data: data);
//       Get.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)} \nHeader : ${jsonEncode(response.requestOptions.headers)}");
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         return response.data;
//       }
//     } on diox.DioException catch (e) {
//       Get.log("StatusCode : ${e.response?.statusCode} \nApi : ${e.response?.requestOptions.uri} \nBody : ${e.response?.requestOptions.data} \nResponse : ${jsonEncode(e.response?.data)} \nHeader : ${jsonEncode(e.response?.requestOptions.headers)}");
//       if (e.response?.data['message'] != null && e.response?.data['message'].runtimeType == String) {
//         showToast(e.response?.data['message']);
//       }
//       return e.response?.data;
//       // rethrow;
//     }
//     return null;
//   }
// }

// import 'package:dio/dio.dart' as dio;
// import 'package:file_picker/file_picker.dart';
// import 'package:schoolweb/core/helper/dio_helper.dart';
// import 'package:schoolweb/core/helper/hive_helper.dart';
// import 'package:schoolweb/model/dashboard_model.dart';
// import 'package:schoolweb/model/get_board_detail_model.dart';
// import 'package:schoolweb/model/leader_board_model.dart';
// import 'package:schoolweb/model/learning_path_model.dart';
// import 'package:schoolweb/model/live_class_user_model.dart';
// import 'package:schoolweb/model/school_details_model.dart';
// import 'package:schoolweb/model/student_detail_model.dart';
// import 'package:schoolweb/model/students_list_model.dart';
// import 'package:schoolweb/model/teache_list_model.dart';
// import 'package:schoolweb/model/teacher_detail_model.dart';
//
// import '../../export.dart';
// import '../../model/notification_model.dart';
//
// class Repository {
//   static Future<Map<String, dynamic>?> register(
//       {String? name,
//       String? phone,
//       String? email,
//       String? password,
//       String? address,
//       String? board,
//       String? avatar}) async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).post(url: Apis.register, body: {
//       "name": name,
//       "avatar": avatar,
//       'phone': phone,
//       'email': email,
//       'password': password,
//       'address': address,
//       'board': board
//     });
//     return data;
//     }
//
//   static Future<Map<String, dynamic>?> login({required String email, required String password}) async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .post(url: Apis.login, body: {"email": email, 'password': password});
//     return data;
//     }
//
//   static Future<Map<String, dynamic>?> updateProfile(
//       {String? name, String? phone, String? email, String? address, String? board, String? avatar}) async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).put(url: Apis.updateProfile, body: {
//       "id": HiveHelper.getToken.toString(),
//       "name": name,
//       "avatar": avatar,
//       'phone': phone,
//       'email': email,
//       'address': address,
//       'board': board
//     });
//
//     return data;
//     }
//
//   static Future<SchoolDetail?> getSchoolProfileDetail({required String schoolId}) async {
//     Map<String, dynamic>? data =
//         await DioApiHelper(isTokeNeeded: true).get(url: '${Apis.profileDetails}=$schoolId');
//     getBoard();
//     SchoolDetail schoolModel = SchoolDetail.fromJson(data?['data']);
//     VarConstants.schoolDetails = schoolModel;
//     HiveHelper.setToken(schoolModel.id.toString());
//     print(VarConstants.schoolDetails?.toJson());
//     return schoolModel;
//     }
//
//   static Future<DashboardModel?> getDashBoardData() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.dashboard}=${HiveHelper.getToken.toString()}');
//     DashboardModel dashboardModel = DashboardModel.fromJson(data!);
//     return dashboardModel;
//     }
//
//   static Future<LeaderBoardModel?> getLeaderBoardData() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.leaderboard}=${HiveHelper.getToken.toString()}');
//     LeaderBoardModel leaderBoardModel = LeaderBoardModel.fromJson(data!);
//     return leaderBoardModel;
//     }
//
//   static Future<Map<String, dynamic>?> uploadFile({
//     PlatformFile? image,
//   }) async {
//     try {
//       Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).multipartPost(
//           url: Apis.uploadFile,
//           data: dio.FormData.fromMap({
//             'file': image != null ? dio.MultipartFile.fromBytes(image.bytes!, filename: image.name) : null,
//           }));
//       return data;
//     } catch (e) {
//       Get.log(e.toString());
//     }
//     return null;
//   }
//
//   static Future<StudentsListModel?> getStudentLists() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.studentList}=${HiveHelper.getToken.toString()}');
//     return StudentsListModel.fromJson(data!);
//     }
//
//   static Future<List> getLearningPathTemplates(
//       {required String category, required String topic, required String subTopic}) async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.learningPathTemplates}category=$category&topic=$topic&subTopic=$subTopic');
//     if (data?['status']) {
//       return data?['data'];
//     }
//     return [];
//   }
//
//   static Future<void> updateConsonantsIndex({
//     required int userId,
//     required int consonantsIndex,
//   }) async {
//     try {
//       await DioApiHelper(isTokeNeeded: false).get(url: 'consonants/$userId/$consonantsIndex');
//       return;
//     } catch (error) {
//       return;
//     }
//   }
//
//   static Future<void> updateAlphabetsIndexIndex({
//     required int userId,
//     required int alphabetsIndex,
//   }) async {
//     try {
//       await DioApiHelper(isTokeNeeded: false).get(url: 'alphabets/$userId/$alphabetsIndex');
//       return;
//     } catch (error) {
//       return;
//     }
//   }
//
//   static Future<void> updateNumbersIndex({
//     required int userId,
//     required int numbersIndex,
//   }) async {
//     try {
//       await DioApiHelper(isTokeNeeded: false).get(url: 'numbers/$userId/$numbersIndex');
//       return;
//     } catch (error) {
//       return;
//     }
//   }
//
//   static Future<bool> submit({
//     required int userId,
//     required String key,
//     required int obtainPoints,
//     required int totalPoints,
//     required List templates,
//     required int progress,
//   }) async {
//     try {
//       Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).post(
//         url: 'learnings',
//         body: {
//           'userId': userId,
//           'key': key,
//           'obtainPoints': obtainPoints,
//           'totalPoints': totalPoints,
//           'templates': templates,
//           'progress': progress
//         },
//       );
//       return data?['status'];
//     } catch (error) {
//       return false;
//     }
//   }
//
//   static Future<StudentDetailModel?> getStudentDetails({required String studentId}) async {
//     Map<String, dynamic>? data =
//         await DioApiHelper(isTokeNeeded: true).get(url: '${Apis.studentProfile}=$studentId');
//     StudentDetailModel studentDetailModel = StudentDetailModel.fromJson(data!);
//     return studentDetailModel;
//     }
//
//   static Future<TeacherListModel?> getTeacherLists() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.teacherList}=${HiveHelper.getToken.toString()}');
//     return TeacherListModel.fromJson(data!);
//     }
//
//   static Future<TeacherDetailModel?> getTeacherDetails({required String teacherId}) async {
//     Map<String, dynamic>? data =
//         await DioApiHelper(isTokeNeeded: true).get(url: '${Apis.teacherProfile}=$teacherId');
//     TeacherDetailModel teacherDetailModel = TeacherDetailModel.fromJson(data!);
//     return teacherDetailModel;
//     }
//
//   static Future<NotificationModel?> getNotificationLists() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.notification}=${HiveHelper.getToken.toString()}');
//     return NotificationModel.fromJson(data!);
//     }
//
//   static Future<LearningPathModel?> getLearningPath() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).get(url: Apis.learningPath);
//     return LearningPathModel.fromJson(data!);
//     }
//
//   static Future<Board?> getBoard() async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false)
//         .get(url: '${Apis.getBoard}/${HiveHelper.getToken.toString()}');
//     Board boardModel = Board.fromJson(data?['data']);
//     VarConstants.boardDetails = boardModel;
//     VarConstants.selectedGrade.value = boardModel.classNo ?? 1;
//     VarConstants.selectedBoard.value = boardModel.board ?? '';
//     print(VarConstants.boardDetails?.toJson());
//     return boardModel;
//     }
//
//   static Future<Map<String, dynamic>?> updateBoard({required String board, required String classNo}) async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).put(body: {
//       'board': board,
//       'classNo': classNo.toString(),
//     }, url: '${Apis.updateBoard}/${HiveHelper.getToken.toString()}');
//     return data;
//     }
//
//   static Future<LiveClassUserModel?> getLiveClassUsers({required String classId}) async {
//     Map<String, dynamic>? data =
//         await DioApiHelper(isTokeNeeded: false).get(url: '${Apis.liveClassUsers}=$classId');
//     return LiveClassUserModel.fromJson(data!);
//     }
//
//   static Future<Map<String, dynamic>?> support(
//       {String? name, String? email, String? message, List<String>? avatar}) async {
//     Map<String, dynamic>? data = await DioApiHelper(isTokeNeeded: false).post(url: Apis.support, body: {
//       "userId": HiveHelper.getToken.toString(),
//       "name": name,
//       'email': email,
//       "message": message,
//       "files": avatar,
//     });
//     return data;
//     }
// }

class Apis {
  static const baseUrl = "https://api.blissiq.cloud/";
  static const imageUrl = "https://api.blissiq.cloud";

  static const register = "school.signup";
  static const login = "school.login";
  static const updateProfile = "school.update";
  static const profileDetails = "school.getDetails?id";
  static const studentList = "school.studentsList?schoolId";
  static const studentProfile = "school.studentDetails?studentId";
  static const teacherList = "school.teachersList?schoolId";
  static const teacherProfile = "school.teacherDetails?teacherId";
  static const dashboard = "school.dashboard?schoolId";
  static const leaderboard = "leaderboard?schoolId";
  static const uploadFile = "upload";
  static const notification = "school.notifications?id";
  static const learningPath = "learningPath";
  static const learningPathTemplates = "learningPath.templates?";
  static const liveClassUsers = "school.liveClassUsers?classId";
  static const support = "school.supportReq";
  static const getBoard = "school.getBoardDetail";
  static const updateBoard = "school.updateBoardDetail";
}

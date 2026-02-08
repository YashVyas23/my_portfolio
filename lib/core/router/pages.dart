

import '../../export.dart';
import '../../src/dashboard_screen.dart';

class Pages {
  List<GetPage<dynamic>> pages = [
    GetPage(name: Routes.dashBoardScreen, page: () => DashboardScreen()),

  ];
}

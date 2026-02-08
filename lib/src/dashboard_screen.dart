import '../export.dart';

class DashboardScreen extends StatelessWidget {
  final controller = Get.put(DashboardController());
  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    VarConstants.width = MediaQuery.of(context).size.width;
    VarConstants.height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: ColorConstants.primaryColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: ColorConstants.grey.withValues(alpha: 0.2),
              ),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal:
                VarConstants.width < 800 ? 24 : VarConstants.width * 0.08,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppString.userName,
                style: TextStyleConstants.w28b,
              ),
              if (VarConstants.width >= 800)
                Row(
                  spacing: 32,
                  children: [
                    _buildNavBarItem(AppString.naveBarHome),
                    _buildNavBarItem(AppString.naveBarAboutMe),
                    _buildNavBarItem(AppString.naveBarProject),
                    _buildNavBarItem(AppString.naveBarContact),
                  ],
                ),
            ],
          ),
        ),
      ),
      body: SizedBox(
        height: VarConstants.height,
        width: VarConstants.width,
        child: CustomScrollView(
          controller: controller.scrollController,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 0),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    HomeSection(),
                    AboutMeSection(),
                    ProjectSection(),
                    ContactSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBarItem(String text) {
    return InkWell(
      onTap: () => controller.changeTab(text),
      overlayColor: WidgetStatePropertyAll(ColorConstants.transparent),
      child: Obx(
        () => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyleConstants.w18regular.copyWith(
                fontWeight: controller.selectedTab.value == text
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: controller.selectedTab.value == text
                    ? ColorConstants.secondLightBlue
                    : ColorConstants.white,
              ),
            ),
            SizedBox(height: 4),
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              height: 2,
              width: controller.selectedTab.value == text ? 20 : 0,
              color: ColorConstants.secondLightBlue,
            )
          ],
        ),
      ),
    );
  }
}

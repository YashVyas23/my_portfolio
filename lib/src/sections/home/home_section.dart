import '../../../export.dart';

class HomeSection extends StatelessWidget {
  final DashboardController controller = Get.find();

  HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = VarConstants.width < 800;
    return Container(
      key: controller.sectionKeys[AppString.naveBarHome],
      padding: EdgeInsets.symmetric(
        vertical:
            isMobile ? VarConstants.height * 0.1 : VarConstants.height * 0.2,
        horizontal: isMobile ? 24 : 0,
      ),
      child: isMobile
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildProfileImage(radius: 120),
                SizedBox(height: 48),
                _buildHomeTextContent(isMobile: true),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildHomeTextContent(isMobile: false),
                _buildProfileImage(radius: 155),
              ],
            ),
    );
  }

  Widget _buildHomeTextContent({required bool isMobile}) {
    return SizedBox(
      width: isMobile ? VarConstants.width : VarConstants.width * 0.5,
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        spacing: VarConstants.height * 0.03,
        children: [
          Text(
            AppString.txtStart,
            style: isMobile
                ? TextStyleConstants.w28b.copyWith(fontSize: 24)
                : TextStyleConstants.w28b,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
          Text(
            AppString.userName,
            style: isMobile
                ? TextStyleConstants.w38b.copyWith(fontSize: 32)
                : TextStyleConstants.w38b,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
          Text(
            AppString.txtAboutMe,
            style: TextStyleConstants.w16regular,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              customButton(
                width: 160,
                text: AppString.naveBarAboutMe,
                icon: Icons.person,
              ),
              customButton(
                width: 160,
                text: AppString.naveBarProject,
                icon: Icons.visibility,
                bgColor: ColorConstants.transparent,
                borderColor: ColorConstants.secondLightBlue,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage({required double radius}) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.transparent,
        borderRadius: BorderRadius.circular(radius + 5),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.secondLightBlue.withValues(alpha: 0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          )
        ],
        border: Border.all(
          color: ColorConstants.secondLightBlue,
          width: 4,
        ),
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundImage: AssetImage(ImageConstants.myImage),
      ),
    );
  }
}

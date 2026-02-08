import '../../../export.dart';

class AboutMeSection extends StatelessWidget {
  final DashboardController controller = Get.find();

  AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: controller.sectionKeys[AppString.naveBarAboutMe],
      width: VarConstants.width,
      padding: EdgeInsets.symmetric(
        horizontal: VarConstants.width < 800 ? 24 : VarConstants.width * 0.08,
        vertical: VarConstants.height * 0.1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.naveBarAboutMe,
            style: TextStyleConstants.db28b
                .copyWith(color: ColorConstants.secondLightBlue),
          ),
          SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildTechIcon(FontAwesomeIcons.flutter, Colors.blue),
              _buildTechIcon(FontAwesomeIcons.android, Colors.green),
              _buildTechIcon(FontAwesomeIcons.apple, Colors.black),
              _buildTechIcon(FontAwesomeIcons.fire, Colors.orange),
            ],
          ),
          SizedBox(height: 24),
          Text(
            AppString.txtAboutMe,
            style: TextStyleConstants.w16regular
                .copyWith(height: 1.5, fontSize: 18),
          ),
          SizedBox(height: 32),
          Text(
            AppString.skillsHeader,
            style: TextStyleConstants.w18bold.copyWith(fontSize: 20),
          ),
          SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSkillRow(AppString.skill1),
              _buildSkillRow(AppString.skill2),
              _buildSkillRow(AppString.skill3),
              _buildSkillRow(AppString.skill4),
              _buildSkillRow(AppString.skill5),
              _buildSkillRow(AppString.skill6),
              _buildSkillRow(AppString.skill7),
              _buildSkillRow(AppString.skill8),
              _buildSkillRow(AppString.skill9),
            ],
          ),
          SizedBox(height: 32),
          Text(
            AppString.txtAboutMeClosing,
            style: TextStyleConstants.w16regular
                .copyWith(height: 1.5, fontSize: 18),
          ),
          SizedBox(height: 32),
          Center(
            child: SizedBox(
              width: 300,
              child: Divider(color: Colors.white, thickness: 2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechIcon(IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 32),
    );
  }

  Widget _buildSkillRow(String skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(Icons.check, size: 16, color: Colors.white),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              skill,
              style: TextStyleConstants.w16regular.copyWith(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

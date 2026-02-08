import 'package:url_launcher/url_launcher.dart';

import '../../../export.dart';

class ProjectSection extends StatelessWidget {
  final DashboardController controller = Get.find();

  ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: controller.sectionKeys[AppString.naveBarProject],
      width: VarConstants.width,
      padding: EdgeInsets.symmetric(
        horizontal: VarConstants.width < 800 ? 24 : VarConstants.width * 0.08,
        vertical: VarConstants.height * 0.1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.projectsHeader,
            style: TextStyleConstants.db28b
                .copyWith(color: ColorConstants.secondLightBlue),
          ),
          SizedBox(height: 16),
          Text(
            AppString.txtProjectsDesc,
            style: TextStyleConstants.w16regular
                .copyWith(height: 1.5, fontSize: 18),
          ),
          SizedBox(height: 48),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              _buildProjectCard(
                title: AppString.project1Title,
                desc: AppString.project1Desc,
                imagePath: 'assets/png/firewood_logo.png',
                hasAppStore: true,
                hasGooglePlay: true,
                androidLink:
                    "https://play.google.com/store/apps/details?id=com.firewood.fetch&hl=en_IN",
                iosLink:
                    "https://apps.apple.com/us/app/firewood-fetch/id6746055993",
              ),
              _buildProjectCard(
                title: AppString.project2Title,
                desc: AppString.project2Desc,
                imagePath: 'assets/png/sehaj_path_kirtan.png',
                hasAppStore: true,
                hasGooglePlay: true,
                androidLink:
                    "https://play.google.com/store/apps/details?id=com.sehajpathkirtan.paid&hl=en_IN",
                iosLink:
                    "https://apps.apple.com/us/app/sehaj-path-kirtan/id6755181745",
              ),
              _buildProjectCard(
                title: AppString.project3Title,
                desc: AppString.project3Desc,
                imagePath: 'assets/png/khalsa_phulwari.png',
                hasAppStore: true,
                hasGooglePlay: true,
                androidLink:
                    "https://play.google.com/store/apps/details?id=com.khalsa.phulwari&pcampaignid=web_share",
                iosLink:
                    "https://apps.apple.com/us/app/khalsa-phulwari/id6745154416",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard({
    required String title,
    required String desc,
    Color? color,
    String? imagePath,
    bool hasAppStore = true,
    bool hasGooglePlay = true,
    String? androidLink,
    String? iosLink,
  }) {
    double cardWidth = VarConstants.width < 800
        ? VarConstants.width
        : (VarConstants.width * 0.84 - 48) / 3;
    if (cardWidth < 300) cardWidth = VarConstants.width - 48;

    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        color: ColorConstants.primaryColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorConstants.grey.withValues(alpha: 0.2)),
      ),
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: color ?? ColorConstants.primaryColor,
              borderRadius: BorderRadius.circular(8),
              image: imagePath != null
                  ? DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.contain,
                    )
                  : null,
            ),
            alignment: Alignment.center,
            child: imagePath == null
                ? Icon(FontAwesomeIcons.image,
                    size: 48, color: Colors.white.withValues(alpha: 0.5))
                : null,
          ),
          SizedBox(height: 24),
          Text(
            title,
            style: TextStyleConstants.w28b
                .copyWith(fontSize: 24, color: ColorConstants.secondLightBlue),
          ),
          SizedBox(height: 12),
          Text(
            desc,
            style: TextStyleConstants.w16regular
                .copyWith(height: 1.5, color: Colors.white70),
          ),
          SizedBox(height: 24),
          Row(
            children: [
              if (iosLink != null && iosLink.isNotEmpty) ...[
                _buildStoreButton(
                    icon: FontAwesomeIcons.apple,
                    storeName: "App Store",
                    url: iosLink),
                SizedBox(width: 12),
              ],
              if (androidLink != null && androidLink.isNotEmpty)
                _buildStoreButton(
                    icon: FontAwesomeIcons.googlePlay,
                    storeName: "Google Play",
                    url: androidLink),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStoreButton(
      {required IconData icon,
      required String storeName,
      required String url}) {
    return InkWell(
      // Wrap in InkWell or GestureDetector
      onTap: () async {
        final Uri uri = Uri.parse(url);
        if (!await launchUrl(uri)) {
          throw Exception('Could not launch $uri');
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Download on the",
                  style: TextStyle(color: Colors.white70, fontSize: 8),
                ),
                Text(
                  storeName,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:url_launcher/url_launcher.dart';

import '../../../export.dart';

class ContactSection extends StatelessWidget {
  final DashboardController controller = Get.find();

  ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = VarConstants.width < 800;
    return Container(
      key: controller.sectionKeys[AppString.naveBarContact],
      width: VarConstants.width,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : VarConstants.width * 0.08,
        vertical: VarConstants.height * 0.1,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildContactInfo(),
                SizedBox(height: 48),
                _buildContactForm(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildContactInfo()),
                SizedBox(width: 48),
                Expanded(child: _buildContactForm()),
              ],
            ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.contactHeader,
          style: TextStyleConstants.db28b
              .copyWith(color: ColorConstants.secondLightBlue),
        ),
        SizedBox(height: 16),
        Text(
          AppString.txtContactDesc,
          style:
              TextStyleConstants.w16regular.copyWith(height: 1.5, fontSize: 18),
        ),
        SizedBox(height: 24),
        Row(
          spacing: 16,
          children: [
            IconButton(
              onPressed: () {
                launchUrl(Uri.parse('https://www.linkedin.com/in/yash-vyas-6377b823b/'));
              },
              icon: Icon(FontAwesomeIcons.linkedin, color: Colors.blueAccent, size: 32),
            ),
            IconButton(
              onPressed: () {
                launchUrl(Uri.parse('https://wa.me/+919426345312'));
              },
              icon: Icon(FontAwesomeIcons.whatsapp,
                  color: Colors.greenAccent, size: 32),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContactForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(AppString.contactSubject),
        SizedBox(height: 16),
        _buildTextField(AppString.contactMessage, maxLines: 5),
        SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstants.secondLightBlue,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(
              AppString.contactSubmit,
              style: TextStyleConstants.w16bold.copyWith(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: ColorConstants.primaryColor.withValues(alpha: 0.5),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: ColorConstants.secondLightBlue),
        ),
        contentPadding: EdgeInsets.all(16),
      ),
    );
  }
}

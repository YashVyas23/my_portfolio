// import 'package:google_fonts/google_fonts.dart';
//
// import '../../export.dart';
//
// Widget appName = Row(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: [
//     Text(
//       'Bliss',
//       style: GoogleFonts.openSans(fontSize: 50, fontWeight: FontWeight.w500, color: ColorConstants.secondaryColor),
//     ),
//     Text(
//       'IQ',
//       style: GoogleFonts.openSans(fontSize: 50, fontWeight: FontWeight.w700, color: ColorConstants.secondaryColor),
//     ),
//   ],
// );
//
// profileTile({required void Function()? onTap,required String icon,required String title,required String point}){
//   return InkWell(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//       decoration: BoxDecoration(color: ColorConstants.skyBlue, borderRadius: BorderRadius.circular(13), border: Border.all(color: ColorConstants.black.withOpacity(0.1))),
//       child: Row(
//         children: [
//           SvgPicture.asset(icon),
//           const SizedBox(
//             width: 8,
//           ),
//           Text(
//             title,
//             style: TextStyleConstants.openSansP16Bold,
//           ),
//           const Spacer(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: ColorConstants.yellow1Light, border: Border.all(color: ColorConstants.yellowDark)),
//             child: Text(
//               point,
//               style: TextStyleConstants.openSansP16Bold,
//             ),
//           ),
//         ],
//       ),
//     ).paddingSymmetric(horizontal: 20),
//   );
// }

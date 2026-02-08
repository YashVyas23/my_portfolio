// import '../../export.dart';
//
// AppBar customAppBar(
//     {bool? isLeadingIcon = false,
//     String? title,
//     bool? isCenterTile = false,
//     List<Widget>? actions,
//     bool? isSearchingWidget = false,
//     TextEditingController? controller,
//     void Function(String)? onChanged,
//     VoidCallback? onBack,
//     String? hintText}) {
//   return AppBar(
//       // backgroundColor: ColorConstants.white,
//       backgroundColor: Colors.transparent,
//       surfaceTintColor: Colors.transparent,
//       leading: (isLeadingIcon == true)
//           ? InkWell(
//               onTap: onBack ??
//                   () {
//                     Get.back();
//                   },
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: SvgPicture.asset(ImageConstants.arrowBack),
//               ),
//             )
//           : null,
//       centerTitle: isCenterTile,
//       title: (isSearchingWidget == true)
//           ? TextField(
//               controller: controller,
//               autofocus: true,
//               cursorColor: ColorConstants.black,
//               decoration: InputDecoration(
//                 hintText: hintText ?? '',
//                 border: InputBorder.none,
//                 hintStyle: const TextStyle(color: ColorConstants.black),
//               ),
//               style: const TextStyle(color: Colors.black),
//               onChanged: onChanged,
//             )
//           : (title ?? '').isNotEmpty
//               ? Text(
//                   title ?? '',
//                   style: TextStyleConstants.openSansP32Bold,
//                 )
//               : const SizedBox(),
//       actions: actions);
// }

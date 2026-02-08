// import 'dart:async';
// import 'dart:html' as html;
// import 'dart:io';
// import 'package:flutter/foundation.dart';
// import 'package:image_picker/image_picker.dart';
//
// import '../../export.dart';
//
// Future<File?>? customImagePicker() {
//   if (kIsWeb) {
//     // For Web
//     return customBottomSheet(options: [
//       BottomSheetOptionModel(
//         name: "Gallery",
//         onTap: () => Get.back(result: "web_gallery"),
//       ),
//     ]).then((source) {
//       if (source != null && source == "web_gallery") {
//         final completer = Completer<File?>();
//         html.FileUploadInputElement uploadInput = html.FileUploadInputElement();
//         uploadInput.accept = 'image/*';
//         uploadInput.click();
//         uploadInput.onChange.listen((event) {
//           final files = uploadInput.files;
//           if (files != null && files.isNotEmpty) {
//             final reader = html.FileReader();
//             reader.readAsDataUrl(files[0]);
//             reader.onLoadEnd.listen((_) {
//               completer.complete(null); // Return null since File is not available on web
//             });
//           } else {
//             completer.complete(null);
//           }
//         });
//         return completer.future;
//       }
//       return null;
//     });
//   } else {
//     // For Mobile/Desktop
//     return customBottomSheet(options: [
//       BottomSheetOptionModel(
//         name: "Gallery",
//         onTap: () => Get.back(result: ImageSource.gallery),
//       ),
//     ]).then((source) {
//       if (source != null) {
//         return ImagePicker().pickImage(source: source, imageQuality: 10).then(
//               (value) async {
//             if (value != null) {
//               return File(value.path);
//             }
//
//             return null;
//           },
//         );
//       }
//       return null;
//     });
//   }
// }
//
// Future<List<File>?>? customMultipleImagePicker() {
//   if (kIsWeb) {
//     // For Web
//     return customBottomSheet(options: [
//       BottomSheetOptionModel(
//         name: "Gallery",
//         onTap: () => Get.back(result: "web_gallery"),
//       ),
//     ]).then((source) {
//       if (source != null && source == "web_gallery") {
//         final completer = Completer<List<File>?>();
//         html.FileUploadInputElement uploadInput = html.FileUploadInputElement();
//         uploadInput.accept = 'image/*';
//         uploadInput.multiple = true;
//         uploadInput.click();
//         uploadInput.onChange.listen((event) {
//           final files = uploadInput.files;
//           if (files != null && files.isNotEmpty) {
//             completer.complete(null); // Return null since File is not available on web
//           } else {
//             completer.complete(null);
//           }
//         });
//         return completer.future;
//       }
//       return null;
//     });
//   } else {
//     // For Mobile/Desktop
//     return customBottomSheet(options: [
//       BottomSheetOptionModel(
//         name: "Gallery",
//         onTap: () async {
//           final images = await ImagePicker().pickMultiImage();
//           if (images.isNotEmpty) {
//             Get.back(result: images.map((image) => File(image.path)).toList());
//           }
//         },
//       ),
//     ]).then((dynamic result) {
//       if (result != null) {
//         return Future.value(result.cast<File>());
//       }
//       return null;
//     });
//   }
// }
//
// Future customBottomSheet({required List<BottomSheetOptionModel> options}) {
//   return Get.bottomSheet(
//     Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         const SizedBox(height: 14),
//         Container(
//           width: 24.96,
//           height: 2.33,
//           decoration: const ShapeDecoration(
//             color: ColorConstants.primaryColor,
//             shape: StadiumBorder(),
//           ),
//         ),
//         const SizedBox(height: 30),
//         ...options.map((e) {
//           return ListTile(
//             onTap: e.onTap,
//             leading: e.icon != null
//                 ? Icon(e.icon)
//                 : Text(e.name, style: TextStyleConstants.b16400),
//             title: (e.icon != null)
//                 ? Text(e.name, style: TextStyleConstants.b16400)
//                 : null,
//           );
//         }),
//         const SizedBox(height: 30),
//       ],
//     ),
//     backgroundColor: ColorConstants.white,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//         topRight: Radius.circular(20),
//         topLeft: Radius.circular(20),
//       ),
//     ),
//   );
// }
//
// class BottomSheetOptionModel {
//   String name;
//   IconData? icon;
//   void Function()? onTap;
//
//   BottomSheetOptionModel({required this.name, this.icon, required this.onTap});
// }

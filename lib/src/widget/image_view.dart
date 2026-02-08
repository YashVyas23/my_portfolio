// import 'dart:io';
//
// import '../../export.dart';
//
//
// class ImageView extends StatelessWidget {
//   final String path;
//   final double? width;
//   final double? height;
//   final File? file;
//   final bool? circleCrop;
//   final BoxFit? fit;
//   final Color? color;
//   final double radius;
//
//   const ImageView(this.path,
//       {super.key,
//         this.width,
//         this.height,
//         this.file,
//         this.circleCrop = false,
//         this.fit,
//         this.radius = 20.0,
//         this.color,});
//
//   @override
//   Widget build(BuildContext context) {
//     Widget imageWidget;
//     if (path.startsWith('http')) {
//       if (path.contains('.svg')) {
//         imageWidget = SvgPicture.network(
//           path,
//           height: height,
//           semanticsLabel: 'Acme Logo',
//           width: width,
//           colorFilter: color != null
//               ? ColorFilter.mode(color ?? Colors.transparent, BlendMode.srcIn)
//               : null,
//           placeholderBuilder: (context) => const Center(
//               child: CircularProgressIndicator(
//                   color: ColorConstants.white, strokeWidth: 1,),),
//           fit: fit ?? BoxFit.none,
//         );
//       } else {
//         imageWidget = CachedNetworkImage(
//           fit: fit,
//           height: height,
//           width: width,
//           imageUrl: path,
//           placeholder: (context, url) => const Center(
//               child: CircularProgressIndicator(
//                   color: ColorConstants.white, strokeWidth: 1,),),
//           errorWidget: (context, url, error) => const Icon(Icons.error),
//         );
//       }
//     } else if (path.startsWith('assets/')) {
//       imageWidget = path.contains('.svg')
//           ? SvgPicture.asset(
//         path,
//         width: width,
//         height: height,
//         colorFilter: color != null
//             ? ColorFilter.mode(
//             color ?? Colors.transparent, BlendMode.srcIn,)
//             : null,
//       )
//           : Image.asset(
//         path,
//         width: width,
//         height: height,
//         fit: fit,
//         color: color,
//       );
//     } else if (file != null) {
//       imageWidget = Image.file(
//         file!,
//         width: width,
//         height: height,
//         fit: fit,
//       );
//     } else {
//       imageWidget = Image.file(
//         File(path),
//         width: width,
//         height: height,
//         fit: fit,
//       );
//     }
//     return circleCrop!
//         ? CircleAvatar(
//         radius: radius,
//         backgroundImage: CachedNetworkImageProvider(path),
//         child: path.startsWith('http')
//             ? const SizedBox()
//             : ClipOval(child: imageWidget),)
//         : imageWidget;
//   }
// }
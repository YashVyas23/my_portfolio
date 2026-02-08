// import 'package:syncfusion_flutter_gauges/gauges.dart';
//
// import '../../export.dart';
//
// Widget buildDistanceTrackerExample({
//   required String avgMarks,
//   String? totalStudent,
//   String? score,
//   required String type,
//   bool? isBottom = true,
//   double? height,
// }) {
//   return Column(
//     children: [
//       SizedBox(
//         height: height ?? 240,
//         child: SfRadialGauge(
//           enableLoadingAnimation: true,
//           axes: <RadialAxis>[
//             RadialAxis(
//               showLabels: false,
//               showTicks: false,
//               radiusFactor: 0.8,
//               maximum: 240,
//               axisLineStyle: const AxisLineStyle(
//                 cornerStyle: CornerStyle.bothCurve,
//                 color: ColorConstants.greyWhite,
//                 thickness: 10,
//               ),
//               annotations: <GaugeAnnotation>[
//                 GaugeAnnotation(
//                   angle: 90,
//                   widget: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: <Widget>[
//                       SvgPicture.asset(ImageConstants.profileCircle),
//                       Text(
//                         avgMarks,
//                         style: TextStyleConstants.openSansGD30w700,
//                       ),
//                       Text(
//                         type,
//                         style: TextStyleConstants.openSansP14Bold.copyWith(color: ColorConstants.primaryColor.withOpacity(0.3)),
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//               pointers: const <GaugePointer>[
//                 RangePointer(
//                   value: 142,
//                   width: 22,
//                   pointerOffset: -6,
//                   cornerStyle: CornerStyle.bothCurve,
//                   color: ColorConstants.yellow,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//       if (isBottom == true)
//         Row(
//           children: [
//             Container(
//               height: 12,
//               width: 12,
//               decoration: BoxDecoration(shape: BoxShape.circle, color: ColorConstants.greyDark.withOpacity(0.3)),
//             ),
//             Text(
//               'Total Students',
//               style: TextStyleConstants.openSansP12Regular,
//             ).paddingSymmetric(horizontal: 6),
//             Text(
//               totalStudent ?? '0',
//               style: TextStyleConstants.openSansP12Regular,
//             ),
//             const Spacer(),
//             Container(
//               height: 12,
//               width: 12,
//               decoration: const BoxDecoration(shape: BoxShape.circle, color: ColorConstants.yellow),
//             ),
//             Text(
//               'Scoring above avg.',
//               style: TextStyleConstants.openSansP12Bold,
//             ).paddingSymmetric(horizontal: 6),
//             Text(
//               score ?? '0',
//               style: TextStyleConstants.openSansP12Bold,
//             ),
//           ],
//         ).paddingSymmetric(horizontal: 14)
//     ],
//   );
// }

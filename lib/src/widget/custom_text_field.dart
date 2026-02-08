// import 'package:flutter/services.dart';
//
// import '../../export.dart';
//
// Widget customTextField({
//   Key? key,
//   Widget? prefix,
//   Widget? suffix,
//   TextStyle? style,
//   TextInputType? keyboardType,
//   List<TextInputFormatter>? inputFormatters,
//   bool? isFilled = false,
//   String? errorText,
//   String? labelText,
//   String? hintText,
//   String? title,
//   bool? showPrefix = true,
//   bool? obscureText,
//   bool? readOnly = false,
//   bool? autocorrect = false,
//   EdgeInsetsGeometry? contentPadding,
//   bool? showCursor = true,
//   TextStyle? hintStyle,
//   FocusNode? focusNode,
//   int? maxLength,
//   int? maxLines,
//   int? minLines,
//   TextAlign? textAlign,
//   Widget? counter,
//   TextInputAction? textInputAction,
//   TextCapitalization? textCapitalization,
//   InputBorder? border,
//   double? radius,
//   TextEditingController? controller,
//   bool? isDense = true,
//   bool hideTitle = false,
//   double? width,
//   void Function(String)? onChanged,
//   void Function()? onTap,
//   void Function(String)? onSubmitted,
//   void Function(PointerDownEvent)? onTapOutside,
//   String? Function(String?)? validator,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       if (!hideTitle)
//         Text(
//           title ?? '',
//           style: TextStyleConstants.p14Bold,
//         ),
//       if (!hideTitle)
//         const SizedBox(
//           height: 8,
//         ),
//       SizedBox(
//         width: width,
//         child: TextFormField(
//           key: key,
//           cursorColor: Colors.black,
//           cursorWidth: 1,
//           controller: controller,
//           style: style ?? TextStyleConstants.b14400,
//           keyboardType: keyboardType,
//           obscureText: obscureText ?? false,
//           inputFormatters: inputFormatters,
//           textCapitalization: textCapitalization ?? TextCapitalization.none,
//           maxLength: maxLength,
//           focusNode: focusNode,
//           textAlign: textAlign ?? TextAlign.start,
//           textInputAction: textInputAction,
//           onChanged: onChanged,
//           showCursor: showCursor,
//           onFieldSubmitted: onSubmitted,
//           onTapOutside: onTapOutside,
//           readOnly: readOnly ?? false,
//           autocorrect: autocorrect ?? false,
//           maxLines: maxLines ?? 1,
//           onTap: onTap,
//           minLines: minLines,
//           validator: validator,
//           decoration: InputDecoration(
//             // suffixText: '*',
//             suffixStyle: TextStyleConstants.b14400,
//             counter: counter,
//             hintText: hintText,
//             hintStyle: hintStyle ?? TextStyleConstants.border16400,
//             fillColor: ColorConstants.white,
//             contentPadding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
//             isDense: isDense ?? true,
//             filled: isFilled ?? false,
//             errorText: errorText,
//             prefixIconConstraints: BoxConstraints(maxHeight: Get.width * 0.1),
//             prefixIcon: prefix,
//             labelText: labelText,
//             focusedBorder: border ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide:
//                       isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.primaryColor),
//                 ),
//             disabledBorder: border ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide:
//                       isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.borderColor),
//                 ),
//             border: border ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide:
//                       isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.borderColor),
//                 ),
//             enabledBorder: border ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide:
//                       isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.borderColor),
//                 ),
//             focusedErrorBorder: border ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide:
//                       isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.borderColor),
//                 ),
//             suffixIconConstraints: BoxConstraints(maxHeight: Get.width * 0.1),
//             suffixIcon: suffix,
//           ),
//         ),
//       ),
//     ],
//   );
// }
//
// InputDecoration inputDecoration({
//   Widget? counter,
//   TextInputAction? textInputAction,
//   TextCapitalization? textCapitalization,
//   InputBorder? border,
//   double? radius,
//   Widget? prefix,
//   Widget? suffix,
//   TextStyle? style,
//   String? errorText,
//   String? labelText,
//   String? hintText,
//   bool? showPrefix = true,
//   bool? readOnly = false,
//   bool? autocorrect = false,
//   EdgeInsetsGeometry? contentPadding,
//   bool? isDense = true,
//   bool? isFilled = false,
//   TextStyle? hintStyle,
// }) {
//   return InputDecoration(
//     // suffixText: '*',
//     suffixStyle: TextStyleConstants.b14400,
//     counter: counter,
//     hintText: hintText,
//     hintStyle: hintStyle,
//     fillColor: ColorConstants.white,
//     contentPadding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//     isDense: isDense ?? true,
//     filled: isFilled ?? false,
//     errorText: errorText,
//     prefixIconConstraints: BoxConstraints(maxHeight: Get.width * 0.1),
//     prefixIcon: prefix,
//     labelText: labelText,
//     focusedBorder: border ??
//         OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.secondaryColor),
//         ),
//     disabledBorder: border ??
//         OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.secondaryColor),
//         ),
//     border: border ??
//         OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.secondaryColor),
//         ),
//     enabledBorder: border ??
//         OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.secondaryColor),
//         ),
//     focusedErrorBorder: border ??
//         OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: isFilled! ? BorderSide.none : const BorderSide(color: ColorConstants.secondaryColor),
//         ),
//     suffixIconConstraints: BoxConstraints(maxHeight: Get.width * 0.1),
//     suffixIcon: suffix,
//   );
// }

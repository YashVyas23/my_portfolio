import '../../export.dart';

Widget customButton(
    {Color? color,
    EdgeInsetsGeometry? margin,
    String? text,
    Widget? child,
    void Function()? onTap,
    TextStyle? style,
    double? width,
    // String? icon,
    IconData? icon,
    double? height,
    Color? bgColor,
    Color? borderColor,
    BorderSide? border}) {
  return ElevatedButton(
    onPressed: onTap,
    style: ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        fixedSize: WidgetStatePropertyAll(
            Size(width ?? VarConstants.width - 36, height ?? 55)),
        backgroundColor:
            WidgetStatePropertyAll(bgColor ?? ColorConstants.secondLightBlue),
        side: WidgetStatePropertyAll(
            BorderSide(width: 2, color: borderColor ?? ColorConstants.grey)),
        padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 14, horizontal: 12)),
        shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)))),
    child: icon != null
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: VarConstants.width * 0.0050,
            children: [
              // SvgPicture.asset(icon),
              // const SizedBox(
              //   width: 18,
              // ),
              Flexible(
                child: Text(
                  text ?? 'Get Started',
                  style: style ?? TextStyleConstants.w18bold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                icon,
                color: ColorConstants.white,
                size: 20,
              ),
            ],
          )
        : Text(text ?? 'Get Started',
            style: style ?? TextStyleConstants.w16bold),
  );
}

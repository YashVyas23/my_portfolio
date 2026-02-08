import 'export.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Yash Vyas',
      debugShowCheckedModeBanner: false,
      getPages: Pages().pages,
      initialRoute: Routes.dashBoardScreen,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: ColorConstants.white),
        useMaterial3: true,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        textTheme: GoogleFonts.interTextTheme(),
        textSelectionTheme: const TextSelectionThemeData(
            selectionHandleColor: ColorConstants.white),
      ),
      builder: (context, child) {
        final data = MediaQuery.of(context);
        VarConstants.width = data.size.width;
        VarConstants.height = data.size.height;
        return MediaQuery(
            data: data.copyWith(textScaler: const TextScaler.linear(1)),
            child: child ?? const SizedBox());
      },
    );
  }
}

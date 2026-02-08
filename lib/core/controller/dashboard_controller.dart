import '../../export.dart';

class DashboardController extends GetxController {
  final selectedTab = AppString.naveBarHome.obs;
  final scrollController = ScrollController();
  RxBool isTabMenuVisible = false.obs;
  OverlayEntry? tabOverlay;

  final sectionKeys = {
    AppString.naveBarHome: GlobalKey(),
    AppString.naveBarAboutMe: GlobalKey(),
    AppString.naveBarProject: GlobalKey(),
    AppString.naveBarContact: GlobalKey(),
  };

  final tabs = [
    AppString.naveBarHome,
    AppString.naveBarAboutMe,
    AppString.naveBarProject,
    AppString.naveBarContact,
  ];

  void changeTab(String tab) async {
    selectedTab.value = tab;

    final keyContext = sectionKeys[tab]?.currentContext;
    if (keyContext != null) {
      await Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
        alignment: 0.1,
      );
    }
  }

  void showTabMenu(BuildContext context) {
    if (tabOverlay != null) return;

    final overlay = Overlay.of(context);
    tabOverlay = OverlayEntry(
      builder: (context) => (MediaQuery.of(context).size.width < 600)
          ? Positioned(
              top: 75,
              left: 0,
              right: 0,
              child: Material(
                color: ColorConstants.appBarColor,
                elevation: 4,
                child: Column(
                  children: tabs.map((tab) {
                    return GestureDetector(
                      excludeFromSemantics: false,
                      onTap: () {
                        changeTab(tab);
                        update();
                      },
                      child: Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        child: Text(
                          tab,
                          style: (selectedTab.value == tab) ? TextStyleConstants.slb16bold : TextStyleConstants.w16bold,
                        ),
                      ),
                    ).paddingSymmetric(vertical: VarConstants.height * 0.01);
                  }).toList(),
                ),
              ),
            )
          : SizedBox(),
    );

    overlay.insert(tabOverlay!);
  }

  void hideTabMenu() {
    tabOverlay?.remove();
    tabOverlay = null;
    isTabMenuVisible.value = false;
  }

  void toggleTabMenu(BuildContext context) {
    if (tabOverlay == null) {
      showTabMenu(context);
      isTabMenuVisible.value = true;
    } else {
      hideTabMenu();
      isTabMenuVisible.value = false;
    }
  }

  void _onScroll() {
    for (final entry in sectionKeys.entries) {
      final context = entry.value.currentContext;
      if (context != null) {
        final box = context.findRenderObject() as RenderBox;
        final position = box.localToGlobal(Offset.zero);
        if (position.dy <= 150 && position.dy > -box.size.height / 2) {
          selectedTab.value = entry.key;
          break;
        }
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }
}

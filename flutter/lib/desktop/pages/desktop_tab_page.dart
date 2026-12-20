import 'package:flutter/material.dart';
import 'package:flutter_hbb/common.dart';
import 'package:flutter_hbb/consts.dart';
import 'package:flutter_hbb/desktop/pages/desktop_home_page.dart';
import 'package:flutter_hbb/desktop/pages/desktop_setting_page.dart';
import 'package:flutter_hbb/desktop/widgets/modern_home_theme.dart';
import 'package:flutter_hbb/desktop/widgets/tabbar_widget.dart';
import 'package:flutter_hbb/models/platform_model.dart';
import 'package:flutter_hbb/models/state_model.dart';
import 'package:get/get.dart';
import 'package:window_manager/window_manager.dart';
// import 'package:flutter/services.dart';

import '../../common/shared_state.dart';

class DesktopTabPage extends StatefulWidget {
  const DesktopTabPage({Key? key}) : super(key: key);

  @override
  State<DesktopTabPage> createState() => _DesktopTabPageState();

  static void onAddSetting(
      {SettingsTabKey initialPage = SettingsTabKey.general}) {
    if (useModernDesktopSettings()) {
      openSettingsPopup(initialPage);
      return;
    }
    try {
      DesktopTabController tabController = Get.find<DesktopTabController>();
      tabController.add(TabInfo(
          key: kTabLabelSettingPage,
          label: kTabLabelSettingPage,
          selectedIcon: Icons.build_sharp,
          unselectedIcon: Icons.build_outlined,
          page: DesktopSettingPage(
            key: const ValueKey(kTabLabelSettingPage),
            initialTabkey: initialPage,
          )));
    } catch (e) {
      debugPrintStack(label: '$e');
    }
  }
}

class _DesktopTabPageState extends State<DesktopTabPage> {
  final tabController = DesktopTabController(tabType: DesktopTabType.main);

  _DesktopTabPageState() {
    ModernHomeTheme.setAccent(
      bind.mainGetLocalOption(key: ModernHomeTheme.accentOptionKey),
    );
    RemoteCountState.init();
    Get.put<DesktopTabController>(tabController);
    tabController.add(TabInfo(
        key: kTabLabelHomePage,
        label: kTabLabelHomePage,
        selectedIcon: Icons.home_sharp,
        unselectedIcon: Icons.home_outlined,
        closable: false,
        page: DesktopHomePage(
          key: const ValueKey(kTabLabelHomePage),
        )));
    if (bind.isIncomingOnly()) {
      tabController.onSelected = (key) {
        if (key == kTabLabelHomePage) {
          windowManager.setSize(getIncomingOnlyHomeSize());
          setResizable(false);
        } else {
          windowManager.setSize(getIncomingOnlySettingsSize());
          setResizable(true);
        }
      };
    }
  }

  @override
  void initState() {
    super.initState();
    // HardwareKeyboard.instance.addHandler(_handleKeyEvent);
  }

  /*
  bool _handleKeyEvent(KeyEvent event) {
    if (!mouseIn && event is KeyDownEvent) {
      print('key down: ${event.logicalKey}');
      shouldBeBlocked(_block, canBeBlocked);
    }
    return false; // allow it to propagate
  }
  */

  @override
  void dispose() {
    // HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    Get.delete<DesktopTabController>();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final modernTitleBar = !bind.isIncomingOnly() &&
        !bind.isCustomClient() &&
        !isMacOS &&
        !kUseCompatibleUiMode;
    final tabWidget = Container(
        child: Scaffold(
            backgroundColor: Theme.of(context).colorScheme.background,
            body: Stack(
              fit: StackFit.expand,
              children: [
                DesktopTab(
                  controller: tabController,
                  modernTitleBar: modernTitleBar,
                  tail: Offstage(
                    offstage: bind.isIncomingOnly() || bind.isDisableSettings(),
                    child: modernTitleBar
                        ? const _DesktopSettingsDropdown()
                        : ActionIcon(
                            message: 'Settings',
                            icon: IconFont.menu,
                            onTap: DesktopTabPage.onAddSetting,
                            isClose: false,
                          ),
                  ),
                ),
                if (modernTitleBar) _settingsOverlay(),
              ],
            )));
    return isMacOS || kUseCompatibleUiMode
        ? tabWidget
        : Obx(
            () => DragToResizeArea(
              resizeEdgeSize: stateGlobal.resizeEdgeSize.value,
              enableResizeEdges: windowManagerEnableResizeEdges,
              child: tabWidget,
            ),
          );
  }

  Widget _settingsOverlay() {
    return Positioned.fill(
      top: kModernMainTabBarHeight,
      child: Obx(() {
        final open = settingsPopupOpen.value;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          reverseDuration: const Duration(milliseconds: 160),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (currentChild, previousChildren) => Stack(
            fit: StackFit.expand,
            children: [
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          ),
          transitionBuilder: (child, animation) {
            final isPopup =
                child.key == const ValueKey('desktop-settings-popup');
            return FadeTransition(
              opacity: animation,
              child: isPopup
                  ? ScaleTransition(
                      scale: Tween<double>(begin: 0.975, end: 1.0)
                          .animate(animation),
                      child: child,
                    )
                  : child,
            );
          },
          child: open
              ? const DesktopSettingsPopup(
                  key: ValueKey('desktop-settings-popup'),
                )
              : const IgnorePointer(
                  key: ValueKey('desktop-settings-closed'),
                  child: SizedBox.expand(),
                ),
        );
      }),
    );
  }
}

({String label, IconData icon}) _settingsMenuInfo(SettingsTabKey key) {
  switch (key) {
    case SettingsTabKey.general:
      return (label: 'General', icon: Icons.tune_rounded);
    case SettingsTabKey.safety:
      return (label: 'Security', icon: Icons.shield_outlined);
    case SettingsTabKey.network:
      return (label: 'Network', icon: Icons.lan_outlined);
    case SettingsTabKey.display:
      return (label: 'Display', icon: Icons.desktop_windows_outlined);
    case SettingsTabKey.account:
      return (label: 'Account', icon: Icons.person_outline_rounded);
    case SettingsTabKey.printer:
      return (label: 'Printer', icon: Icons.print_outlined);
    case SettingsTabKey.about:
      return (label: 'About', icon: Icons.info_outline_rounded);
  }
}

class _DesktopSettingsDropdown extends StatefulWidget {
  const _DesktopSettingsDropdown();

  @override
  State<_DesktopSettingsDropdown> createState() =>
      _DesktopSettingsDropdownState();
}

class _DesktopSettingsDropdownState extends State<_DesktopSettingsDropdown> {
  bool _hovered = false;
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final active = _hovered || _open;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: PopupMenuButton<SettingsTabKey>(
        tooltip: translate('Settings'),
        padding: EdgeInsets.zero,
        position: PopupMenuPosition.under,
        offset: const Offset(0, 6),
        constraints: const BoxConstraints(minWidth: 204),
        color: ModernHomeTheme.surface(context),
        elevation: 14,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: ModernHomeTheme.border(context)),
        ),
        onOpened: () => setState(() => _open = true),
        onCanceled: () => setState(() => _open = false),
        onSelected: (key) {
          setState(() => _open = false);
          DesktopSettingPage.switch2page(key);
        },
        itemBuilder: (menuContext) {
          return DesktopSettingPage.tabKeys.map((key) {
            final info = _settingsMenuInfo(key);
            return PopupMenuItem<SettingsTabKey>(
              value: key,
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: ModernHomeTheme.accentSoft(menuContext),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      info.icon,
                      size: 16,
                      color: ModernHomeTheme.accent(menuContext),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    translate(info.label),
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: ModernHomeTheme.textPrimary(menuContext),
                    ),
                  ),
                ],
              ),
            );
          }).toList();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 130),
          curve: Curves.easeOut,
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: active
                ? ModernHomeTheme.surfaceMuted(context)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(
            Icons.settings_outlined,
            size: 18,
            color: active
                ? ModernHomeTheme.accent(context)
                : ModernHomeTheme.textSecondary(context),
          ),
        ),
      ),
    );
  }
}

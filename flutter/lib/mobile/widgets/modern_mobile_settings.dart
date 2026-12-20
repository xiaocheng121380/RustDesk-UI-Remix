import 'package:flutter/material.dart';
import 'package:flutter_hbb/desktop/widgets/modern_home_theme.dart';
import 'package:flutter_hbb/models/platform_model.dart';
import 'package:get/get.dart';
import 'package:settings_ui/settings_ui.dart';

/// Mobile equivalent of the refreshed settings surface.
///
/// The settings_ui package supplies the declarative sections/tiles, but its
/// Android renderer uses flat, full-width rows. This renderer keeps those
/// descriptors and draws them as modern grouped cards with accent controls.
class ModernMobileSettingsList extends StatelessWidget {
  const ModernMobileSettingsList({
    Key? key,
    required this.sections,
    this.padding,
  }) : super(key: key);

  final List<AbstractSettingsSection> sections;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (final section in sections) {
      if (section is SettingsSection) {
        children.add(_ModernMobileSection(section: section));
      } else if (section is CustomSettingsSection) {
        children.add(Padding(
          padding: const EdgeInsets.only(top: 8),
          child: section.child,
        ));
      } else {
        children.add(section);
      }
    }
    return ListView(
      padding: padding ?? const EdgeInsets.fromLTRB(14, 2, 14, 28),
      children: children,
    );
  }
}

class _ModernMobileSection extends StatelessWidget {
  const _ModernMobileSection({required this.section});

  final SettingsSection section;

  @override
  Widget build(BuildContext context) {
    final title = section.title;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 0, 6, 9),
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 15,
                    decoration: BoxDecoration(
                      color: ModernHomeTheme.accent(context),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                        color: ModernHomeTheme.textSecondary(context),
                      ),
                      child: title,
                    ),
                  ),
                ],
              ),
            ),
          Container(
            decoration: BoxDecoration(
              color: ModernHomeTheme.surface(context),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ModernHomeTheme.border(context)),
              boxShadow: ModernHomeTheme.cardShadow(context),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var index = 0; index < section.tiles.length; index++) ...[
                  _buildTile(context, section.tiles[index]),
                  if (index < section.tiles.length - 1)
                    Divider(
                      height: 1,
                      thickness: 1,
                      indent: 62,
                      endIndent: 14,
                      color: ModernHomeTheme.border(context).withOpacity(0.75),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(BuildContext context, AbstractSettingsTile tile) {
    if (tile is SettingsTile) {
      return _ModernSettingsTile(tile: tile);
    }
    if (tile is CustomSettingsTile) {
      return tile.child;
    }
    return tile;
  }
}

class _ModernSettingsTile extends StatefulWidget {
  const _ModernSettingsTile({required this.tile});

  final SettingsTile tile;

  @override
  State<_ModernSettingsTile> createState() => _ModernSettingsTileState();
}

class _ModernSettingsTileState extends State<_ModernSettingsTile> {
  late bool _value;

  SettingsTile get tile => widget.tile;

  bool get _isSwitch => tile.tileType == SettingsTileType.switchTile;

  @override
  void initState() {
    super.initState();
    _value = tile.initialValue ?? false;
  }

  @override
  void didUpdateWidget(covariant _ModernSettingsTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.tile.initialValue ?? false;
    final next = tile.initialValue ?? false;
    if (previous != next) {
      _value = next;
    }
  }

  void _toggle(bool value) {
    if (!tile.enabled || tile.onToggle == null) return;
    setState(() => _value = value);
    tile.onToggle?.call(value);
  }

  VoidCallback? _tapAction(BuildContext context) {
    if (!tile.enabled) return null;
    if (_isSwitch) {
      if (tile.onToggle != null) return () => _toggle(!_value);
      if (tile.onPressed != null) return () => tile.onPressed!(context);
      return null;
    }
    if (tile.onPressed != null) return () => tile.onPressed!(context);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final enabled = tile.enabled;
    final accentColor = ModernHomeTheme.accent(context);
    final titleColor = enabled
        ? ModernHomeTheme.textPrimary(context)
        : ModernHomeTheme.textMuted(context);
    final secondaryColor = enabled
        ? ModernHomeTheme.textSecondary(context)
        : ModernHomeTheme.textMuted(context);
    final leading = tile.leading;
    final trailing = tile.trailing;
    final value = tile.value;
    final description = tile.description;
    final action = _tapAction(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: action,
        highlightColor: Colors.transparent,
        splashColor: ModernHomeTheme.accent(context).withOpacity(0.08),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 11, 10, 11),
          child: Row(
            children: [
              if (leading != null)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: enabled
                          ? ModernHomeTheme.accentSoft(context)
                          : ModernHomeTheme.surfaceMuted(context),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: IconTheme(
                      data: IconTheme.of(context).copyWith(
                        color: enabled
                            ? accentColor
                            : ModernHomeTheme.textMuted(context),
                        size: 19,
                      ),
                      child: leading,
                    ),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 15.2,
                        fontWeight: FontWeight.w500,
                        height: 1.32,
                        color: titleColor,
                      ),
                      child: tile.title,
                    ),
                    if (value != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: DefaultTextStyle(
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.4,
                            color: secondaryColor,
                          ),
                          child: value,
                        ),
                      )
                    else if (description != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: DefaultTextStyle(
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.4,
                            color: secondaryColor,
                          ),
                          child: description,
                        ),
                      ),
                  ],
                ),
              ),
              if (trailing != null)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: IconTheme(
                    data: IconTheme.of(context).copyWith(
                      size: 18,
                      color: ModernHomeTheme.textSecondary(context),
                    ),
                    child: trailing,
                  ),
                )
              else if (_isSwitch)
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Transform.scale(
                    scale: 0.82,
                    alignment: Alignment.centerRight,
                    child: Switch.adaptive(
                      value: _value,
                      onChanged:
                          enabled && tile.onToggle != null ? _toggle : null,
                      activeColor: ModernHomeTheme.action(context),
                      activeTrackColor:
                          ModernHomeTheme.action(context).withOpacity(0.55),
                      inactiveThumbColor: ModernHomeTheme.textMuted(context),
                      inactiveTrackColor: ModernHomeTheme.border(context),
                    ),
                  ),
                )
              else if (action != null)
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: ModernHomeTheme.textMuted(context),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class MobileAccentPicker extends StatelessWidget {
  const MobileAccentPicker({Key? key}) : super(key: key);

  Future<void> _select(String id) async {
    final changed = ModernHomeTheme.setAccent(id);
    await bind.mainSetLocalOption(
      key: ModernHomeTheme.accentOptionKey,
      value: ModernHomeTheme.currentAccentId,
    );
    if (changed) {
      Get.forceAppUpdate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final current = ModernHomeTheme.currentAccent;
      return Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.palette_outlined,
                  size: 17,
                  color: ModernHomeTheme.accent(context),
                ),
                const SizedBox(width: 8),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 180),
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: ModernHomeTheme.textPrimary(context),
                  ),
                  child: Text(current.label),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final palette in ModernHomeTheme.accents)
                  _MobileAccentSwatch(
                    palette: palette,
                    selected: palette.id == current.id,
                    onTap: () => _select(palette.id),
                  ),
              ],
            ),
          ],
        ),
      );
    });
  }
}

class _MobileAccentSwatch extends StatelessWidget {
  const _MobileAccentSwatch({
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final HomeAccent palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ringColor = dark ? palette.darkAccent : palette.lightAccent;
    return Tooltip(
      message: palette.label,
      child: Semantics(
        button: true,
        selected: selected,
        label: palette.label,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            width: 38,
            height: 38,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? ringColor : Colors.transparent,
                width: 2,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: dark ? palette.darkGradient : palette.lightGradient,
                ),
              ),
              child: selected
                  ? const Icon(
                      Icons.check_rounded,
                      size: 19,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

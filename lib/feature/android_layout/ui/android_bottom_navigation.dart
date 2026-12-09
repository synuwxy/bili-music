import 'package:bilimusic/common/bm_icons.dart';
import 'package:bilimusic/common/util/color_util.dart';
import 'package:bilimusic/feature/android_layout/ui/android_layout_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class AndroidBottomNavigation extends StatelessWidget {
  const AndroidBottomNavigation({
    super.key,
    required this.navigationShell,
    required this.useGlass,
    required this.onSelectBranch,
  });

  static const _tabs =
      <({String path, String label, IconData icon, IconData activeIcon})>[
        (
          path: '/home',
          label: '首页',
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded,
        ),
        (
          path: androidFavoriteUpsPath,
          label: 'UP主',
          icon: BmIcons.bilier,
          activeIcon: BmIcons.bilier,
        ),
        (
          path: androidFavoritesPath,
          label: '收藏',
          icon: Icons.favorite_border_rounded,
          activeIcon: Icons.favorite_rounded,
        ),
        (
          path: '/profile',
          label: '我的',
          icon: Icons.person_outline_rounded,
          activeIcon: Icons.person_rounded,
        ),
      ];

  final StatefulNavigationShell navigationShell;
  final bool useGlass;
  final ValueChanged<int> onSelectBranch;

  @override
  Widget build(BuildContext context) {
    final List<StatefulShellBranch> branches = navigationShell.route.branches;
    final List<int> indices = <int>[
      for (final tab in _tabs)
        branches.indexWhere(
          (branch) => branch.routes.whereType<GoRoute>().any(
            (route) => route.path == tab.path,
          ),
        ),
    ];
    final int selectedIndex = indices.indexOf(navigationShell.currentIndex);
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    if (useGlass) {
      return GlassTabBar.bottom(
        settings: LiquidGlassSettings(
          thickness: 14,
          refractiveIndex: 1.15,
          lightIntensity: 0.35,
          fresnelStrength: 0.4,
          chromaticAberration: 0.05,
          blur: 3,
          saturation: 0.7,
          ambientStrength: 1,
          glassColor:
              GlassThemeData.of(context).settingsFor(context)?.glassColor ??
              const LiquidGlassSettings().glassColor,
        ),
        barHeight: 52,
        horizontalPadding: 0,
        verticalPadding: 4,
        iconSize: 20,
        unselectedIconColor: colors.onSurface,
        selectedIconColor: colors.primary,
        indicatorColor: ColorUtil.getLight(colors.primary)
            .withValues(alpha: 0.2),
        tabs: <GlassTab>[
          for (final tab in _tabs)
            GlassTab(
              icon: Icon(tab.icon),
              activeIcon: Icon(tab.activeIcon),
              label: tab.label,
            ),
        ],
        selectedIndex: selectedIndex,
        onTabSelected: (int index) => onSelectBranch(indices[index]),
      );
    }

    return Material(
      color: colors.surface,
      elevation: 3,
      shape: StadiumBorder(
        side: BorderSide(color: colors.primary.withValues(alpha: 0.08)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 52,
        child: Row(
          children: <Widget>[
            for (final (index, tab) in _tabs.indexed)
              Expanded(
                child: Semantics(
                  button: true,
                  selected: selectedIndex == index,
                  child: InkWell(
                    onTap: () => onSelectBranch(indices[index]),
                    customBorder: const StadiumBorder(),
                    child: Ink(
                      decoration: ShapeDecoration(
                        color: selectedIndex == index
                            ? colors.primary.withValues(alpha: 0.12)
                            : Colors.transparent,
                        shape: const StadiumBorder(),
                      ),
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(
                                selectedIndex == index
                                    ? tab.activeIcon
                                    : tab.icon,
                                size: 20,
                                color: selectedIndex == index
                                    ? colors.primary
                                    : colors.onSurfaceVariant,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                tab.label,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: selectedIndex == index
                                      ? colors.primary
                                      : colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

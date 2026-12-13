import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:prism_ui/prism_ui.dart';

import 'l10n.dart';
import 'pages/components_page.dart';
import 'pages/glass_motion_page.dart';
import 'pages/lists_routes_page.dart';
import 'pages/wallpaper_theme_page.dart';
import 'state/showcase_state.dart';
import 'wallpaper_layer.dart';

void main() {
  runApp(const PrismShowcaseApp());
}

class PrismShowcaseApp extends StatefulWidget {
  const PrismShowcaseApp({super.key});

  @override
  State<PrismShowcaseApp> createState() => _PrismShowcaseAppState();
}

class _PrismShowcaseAppState extends State<PrismShowcaseApp> {
  final ShowcaseState _state = ShowcaseState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final colorScheme = ColorScheme.fromSeed(
          seedColor: _state.seedColor,
          brightness: _state.brightness,
          style: _state.colorStyle,
        );

        final liquidGlassMode = !_state.liquidGlassEnabled
            ? LiquidGlassMode.none
            : (_state.ultraGlass
                ? LiquidGlassMode.ultra
                : LiquidGlassMode.standard);

        return PrismApp(
          title: 'Prism UI Showcase',
          theme: ThemeData(colorScheme: colorScheme),
          liquidGlass: liquidGlassMode,
          localizationsDelegates: const [
            ShowcaseUiLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          builder: (context, child) {
            final size = MediaQuery.sizeOf(context);
            return ViewScope(
              size: size,
              isMobile: size.width < 600,
              child: WallpaperLayer(
                state: _state,
                child: child!,
              ),
            );
          },
          home: ShowcaseHome(state: _state),
        );
      },
    );
  }
}

class ShowcaseHome extends StatefulWidget {
  const ShowcaseHome({super.key, required this.state});
  final ShowcaseState state;

  @override
  State<ShowcaseHome> createState() => _ShowcaseHomeState();
}

class _ShowcaseHomeState extends State<ShowcaseHome> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      GlassMotionPage(state: widget.state),
      const ComponentsPage(),
      WallpaperThemePage(state: widget.state),
      const ListsRoutesPage(),
    ];

    const titles = ['玻璃与动效', '组件总览', '壁纸与主题', '转场与列表'];

    return Stack(
      children: [
        PrismScaffold(
          backgroundColor: const Color(0x00000000),
          appBar: AppBar(
            title: Text(titles[_selectedIndex]),
          ),
          body: IndexedStack(
            index: _selectedIndex,
            children: pages,
          ),
        ),
        PositionedDirectional(
          start: 16,
          end: 16,
          bottom: 16,
          child: SafeArea(
            top: false,
            child: NavigationDock(
              selectedIndex: _selectedIndex,
              onSelected: (index) => setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDockDestination(
                  glyph: Glyphs.sparkles,
                  label: '玻璃动效',
                ),
                NavigationDockDestination(
                  glyph: Glyphs.layers,
                  label: '组件库',
                ),
                NavigationDockDestination(
                  glyph: Glyphs.palette,
                  label: '壁纸主题',
                ),
                NavigationDockDestination(
                  glyph: Glyphs.list,
                  label: '列表转场',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

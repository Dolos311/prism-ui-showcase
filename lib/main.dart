import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:prism_ui/prism_ui.dart';

import 'l10n.dart';
import 'pages/components_page.dart';
import 'pages/glass_motion_page.dart';
import 'pages/lists_routes_page.dart';
import 'pages/wallpaper_theme_page.dart';
import 'showcase_widgets.dart';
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

        // Null draws no glass; standard/ultra are the two quality tiers.
        final liquidGlass = !_state.liquidGlassEnabled
            ? null
            : (_state.ultraGlass
                ? LiquidGlassQuality.ultra
                : LiquidGlassQuality.standard);

        return PrismApp(
          title: 'Prism UI Showcase',
          theme: ThemeData(
            colorScheme: colorScheme,
            scaffoldBackgroundColor: const Color(0x00000000),
          ),
          liquidGlass: liquidGlass,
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
  final ValueNotifier<bool> _loading = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _loading.dispose();
    super.dispose();
  }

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
          bar: ScaffoldBar(
            isCompact: false,
            listenable: _loading,
            loading: _loading,
            backgroundColor: const Color(0x00000000),
            builder: (context) => AppBar(
              title: Text(titles[_selectedIndex]),
            ),
          ),
          body: IndexedStack(
            index: _selectedIndex,
            children: pages,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: NavigationDock(
            selectedIndex: _selectedIndex,
            onSelected: (index) => setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDockDestination(
                glyph: ShowcaseGlyphs.sparkles,
                label: '玻璃动效',
              ),
              NavigationDockDestination(
                glyph: ShowcaseGlyphs.layers,
                label: '组件库',
              ),
              NavigationDockDestination(
                glyph: ShowcaseGlyphs.palette,
                label: '壁纸主题',
              ),
              NavigationDockDestination(
                glyph: ShowcaseGlyphs.list,
                label: '列表转场',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

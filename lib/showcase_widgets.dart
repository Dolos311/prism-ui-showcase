import 'package:flutter/widgets.dart';
import 'package:prism_ui/icons/icons.dart';
import 'package:prism_ui/prism_ui.dart';

/// Custom dock glyphs drawn on prism_ui's own glyph engine (the package
/// only ships the glyphs its components draw themselves).
abstract final class ShowcaseGlyphs {
  static const sparkles = Glyph([
    GlyphPolyline([
      GlyphVertex(12, 3),
      GlyphVertex(14.2, 9.8),
      GlyphVertex(21, 12),
      GlyphVertex(14.2, 14.2),
      GlyphVertex(12, 21),
      GlyphVertex(9.8, 14.2),
      GlyphVertex(3, 12),
      GlyphVertex(9.8, 9.8),
    ], closed: true),
  ]);

  static const layers = Glyph([
    GlyphPolyline([
      GlyphVertex(12, 4),
      GlyphVertex(20, 8.5),
      GlyphVertex(12, 13),
      GlyphVertex(4, 8.5),
    ], closed: true),
    GlyphPolyline([
      GlyphVertex(4, 13),
      GlyphVertex(12, 17.5),
      GlyphVertex(20, 13),
    ], role: GlyphRole.line),
    GlyphPolyline([
      GlyphVertex(4, 17.5),
      GlyphVertex(12, 22),
      GlyphVertex(20, 17.5),
    ], role: GlyphRole.line),
  ]);

  static const palette = Glyph([
    GlyphCircle(12, 12, 8.5),
    GlyphCircle(8.5, 9.5, 1.6, solid: true),
    GlyphCircle(15.5, 9.5, 1.6, solid: true),
    GlyphCircle(9, 15.5, 1.6, solid: true),
  ]);

  static const list = Glyph([
    GlyphPolyline([GlyphVertex(9, 6), GlyphVertex(20, 6)],
        role: GlyphRole.line),
    GlyphPolyline([GlyphVertex(9, 12), GlyphVertex(20, 12)],
        role: GlyphRole.line),
    GlyphPolyline([GlyphVertex(9, 18), GlyphVertex(20, 18)],
        role: GlyphRole.line),
    GlyphCircle(5, 6, 1.4, solid: true),
    GlyphCircle(5, 12, 1.4, solid: true),
    GlyphCircle(5, 18, 1.4, solid: true),
  ]);
}

/// A scrolling page built on [PrismListView] from a plain child list.
class PageList extends StatelessWidget {
  const PageList({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return PrismListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}

/// A section title with an optional caption, via [ListHeader].
class Section extends StatelessWidget {
  const Section({super.key, required this.title, this.caption});

  final String title;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    return ListHeader(
      title: title,
      caption: caption,
      padding: EdgeInsets.zero,
    );
  }
}

/// Rows grouped on one card surface with hairline separators.
class GroupCard extends StatelessWidget {
  const GroupCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Divider(height: 1),
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// A tappable [ListRow] (ListRow itself has no tap handler).
class TapRow extends StatelessWidget {
  const TapRow({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressRegion(
      onTap: onTap,
      child: ListRow(title: title, subtitle: subtitle, trailing: trailing),
    );
  }
}

/// A liquid-glass pane with the regular glass style.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, this.radius = 28, required this.child});

  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      style: LiquidGlassStyle.regular(context.colorScheme),
      borderRadius: BorderRadius.circular(radius),
      child: child,
    );
  }
}

import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:prism_ui/prism_ui.dart';
import '../state/showcase_state.dart';

class WallpaperThemePage extends StatelessWidget {
  const WallpaperThemePage({super.key, required this.state});
  final ShowcaseState state;

  static const List<Color> _seedColors = [
    Color(0xFF007AFF), // iOS Blue
    Color(0xFFFF3B30), // Coral Red
    Color(0xFFFF9500), // Amber
    Color(0xFF34C759), // Emerald
    Color(0xFFAF52DE), // Violet
    Color(0xFF00C7BE), // Teal
    Color(0xFFFF2D55), // Pink
    Color(0xFF5856D6), // Indigo
  ];

  Future<void> _pickWallpaper() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      state.setCustomWallpaper(File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PrismListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        SectionHeader(
          title: const Text('自定义壁纸（用于观察液态玻璃折射）'),
          caption: const Text('可从安卓相册选图，或切换高对比度内置动态壁纸'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: FilledButton(
                onPressed: _pickWallpaper,
                child: const Text('从相册选择壁纸'),
              ),
            ),
            if (state.customWallpaper != null) ...[
              const SizedBox(width: 12),
              TonalButton(
                onPressed: state.clearCustomWallpaper,
                child: const Text('恢复内置'),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        ListGroup(
          children: [
            for (final preset in PresetWallpaper.values)
              ListRow(
                title: Text(preset.title),
                subtitle: Text(preset.subtitle),
                trailing: state.customWallpaper == null && state.preset == preset
                    ? const Icon(Glyphs.check)
                    : null,
                onTap: () => state.selectPreset(preset),
              ),
          ],
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('壁纸模糊与压暗调节'),
          caption: const Text('调低模糊度可更直观看到玻璃边缘的像素折射效果'),
        ),
        const SizedBox(height: 8),
        ListGroup(
          children: [
            ListRow(
              title: const Text('背景高斯模糊'),
              subtitle: Text('${state.wallpaperBlur.toStringAsFixed(1)} px'),
              trailing: SizedBox(
                width: 150,
                child: Slider(
                  value: state.wallpaperBlur / 24.0,
                  onChanged: (v) => state.setWallpaperBlur(v * 24.0),
                ),
              ),
            ),
            ListRow(
              title: const Text('背景压暗遮罩'),
              subtitle: Text('${(state.wallpaperDim * 100).round()}%'),
              trailing: SizedBox(
                width: 150,
                child: Slider(
                  value: state.wallpaperDim / 0.7,
                  onChanged: (v) => state.setWallpaperDim(v * 0.7),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('外观与 4 套 ColorStyle 风格'),
          caption: const Text('单一种子色自动推导出全套浅色/深色配色'),
        ),
        const SizedBox(height: 8),
        SegmentedControl<Brightness>(
          value: state.brightness,
          onChanged: state.setBrightness,
          segments: const [
            SegmentedControlSegment(value: Brightness.light, label: Text('浅色模式')),
            SegmentedControlSegment(value: Brightness.dark, label: Text('深色模式')),
          ],
        ),
        const SizedBox(height: 12),
        SegmentedControl<ColorStyle>(
          value: state.colorStyle,
          onChanged: state.setColorStyle,
          segments: const [
            SegmentedControlSegment(value: ColorStyle.vivid, label: Text('Vivid')),
            SegmentedControlSegment(value: ColorStyle.tinted, label: Text('Tinted')),
            SegmentedControlSegment(value: ColorStyle.soft, label: Text('Soft')),
            SegmentedControlSegment(value: ColorStyle.monochrome, label: Text('Mono')),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _seedColors.map((color) {
            final selected = state.seedColor == color;
            return GestureDetector(
              onTap: () => state.setSeedColor(color),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: selected
                      ? Border.all(color: const Color(0xFFFFFFFF), width: 3)
                      : null,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

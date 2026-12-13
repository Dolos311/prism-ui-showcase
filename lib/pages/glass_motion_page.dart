import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';
import 'state/showcase_state.dart';

class GlassMotionPage extends StatefulWidget {
  const GlassMotionPage({super.key, required this.state});
  final ShowcaseState state;

  @override
  State<GlassMotionPage> createState() => _GlassMotionPageState();
}

class _GlassMotionPageState extends State<GlassMotionPage> {
  int _segmentIndex = 0;
  bool _switchA = true;
  bool _switchB = false;
  bool _checkA = true;
  bool _checkB = false;
  double _sliderValue = 0.65;
  Offset _lensOffset = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;

    return PrismListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        _GlassHeroLens(
          offset: _lensOffset,
          onPanUpdate: (delta) => setState(() {
            _lensOffset += delta;
          }),
          onPanEnd: () => setState(() {
            _lensOffset = Offset.zero;
          }),
        ),
        const SizedBox(height: 16),
        SectionHeader(
          title: const Text('液态玻璃档位'),
          caption: const Text('实时切换无 / 标准 / 增强玻璃，对比底栏与控件透镜效果'),
        ),
        const SizedBox(height: 8),
        SegmentedControl<int>(
          value: widget.state.liquidGlassEnabled
              ? (widget.state.ultraGlass ? 2 : 1)
              : 0,
          onChanged: (val) {
            if (val == 0) {
              widget.state.setLiquidGlassEnabled(false);
            } else if (val == 1) {
              widget.state.setLiquidGlassEnabled(true);
              widget.state.setUltraGlass(false);
            } else {
              widget.state.setLiquidGlassEnabled(true);
              widget.state.setUltraGlass(true);
            }
          },
          segments: const [
            SegmentedControlSegment(value: 0, label: Text('关闭')),
            SegmentedControlSegment(value: 1, label: Text('标准玻璃')),
            SegmentedControlSegment(value: 2, label: Text('增强透镜')),
          ],
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('胶囊分段控制器 & 弹簧手势'),
          caption: const Text('点击或按住滑块拖动，观察物理回弹与文字同步过渡'),
        ),
        const SizedBox(height: 8),
        SegmentedControl<int>(
          value: _segmentIndex,
          onChanged: (v) => setState(() => _segmentIndex = v),
          segments: const [
            SegmentedControlSegment(value: 0, label: Text('折射')),
            SegmentedControlSegment(value: 1, label: Text('色散')),
            SegmentedControlSegment(value: 2, label: Text('弹簧')),
            SegmentedControlSegment(value: 3, label: Text('高光')),
          ],
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('玻璃开关、滑块与复选框'),
          caption: const Text('长按 Switch 开关不放，滑块会化为透明玻璃透镜'),
        ),
        const SizedBox(height: 8),
        ListGroup(
          children: [
            ListRow(
              title: const Text('长按变透明透镜（Switch）'),
              subtitle: const Text('按住滑块感受阻尼膨胀与玻璃折射'),
              trailing: Switch(
                value: _switchA,
                onChanged: (v) => setState(() => _switchA = v),
              ),
            ),
            ListRow(
              title: const Text('实时物理回弹开关'),
              trailing: Switch(
                value: _switchB,
                onChanged: (v) => setState(() => _switchB = v),
              ),
            ),
            ListRow(
              title: const Text('玻璃滑块（Slider）'),
              subtitle: Text('当前进度：${(_sliderValue * 100).round()}%'),
              trailing: SizedBox(
                width: 150,
                child: Slider(
                  value: _sliderValue,
                  onChanged: (v) => setState(() => _sliderValue = v),
                ),
              ),
            ),
            ListRow(
              title: const Text('复选框 A（Checkbox）'),
              trailing: Checkbox(
                value: _checkA,
                onChanged: (v) => setState(() => _checkA = v ?? false),
              ),
            ),
            ListRow(
              title: const Text('复选框 B（Checkbox）'),
              trailing: Checkbox(
                value: _checkB,
                onChanged: (v) => setState(() => _checkB = v ?? false),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('按钮按压膨胀反馈'),
          caption: const Text('使用超椭圆连续圆角与统一的弹簧按压曲线'),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: () {},
              child: const Text('FilledButton'),
            ),
            TonalButton(
              onPressed: () {},
              child: const Text('TonalButton'),
            ),
            OutlineButton(
              onPressed: () {},
              child: const Text('OutlineButton'),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'TextButton',
                style: TextStyle(color: colors.primary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GlassHeroLens extends StatelessWidget {
  const _GlassHeroLens({
    required this.offset,
    required this.onPanUpdate,
    required this.onPanEnd,
  });

  final Offset offset;
  final ValueChanged<Offset> onPanUpdate;
  final VoidCallback onPanEnd;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) => onPanUpdate(details.delta),
      onPanEnd: (_) => onPanEnd(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.elasticOut,
        transform: Matrix4.translationValues(offset.dx, offset.dy, 0),
        child: LiquidGlass(
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '可拖拽液态玻璃透镜',
                  style: context.textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  '按住并拖动这张卡片，观察背后自定义壁纸在玻璃边缘的折射、高光与松手后的弹性回位。',
                  style: context.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/widgets.dart';
import 'package:prism_ui/icons/icons.dart';
import 'package:prism_ui/prism_ui.dart';

import '../showcase_widgets.dart';

class ListsRoutesPage extends StatelessWidget {
  const ListsRoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageList(
      children: [
        const Section(
          title: 'OpenContainer 路由转场',
          caption: '支持 Push 侧滑与 Zoom 缩放两种容器展开方式',
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: OpenContainer(
                transition: OpenContainerTransition.push,
                openBuilder: (context, _) =>
                    const _DetailShowcasePage(mode: 'Push 侧滑转场'),
                closedBuilder: (context, open) => GlassCard(
                  radius: 20,
                  child: GestureDetector(
                    onTap: open,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Push 模式',
                            style: AppTextStyle.headline
                                .of(context, emphasized: true),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '点击展开二级页',
                            style: AppTextStyle.subheadline.of(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OpenContainer(
                transition: OpenContainerTransition.zoom,
                openBuilder: (context, _) =>
                    const _DetailShowcasePage(mode: 'Zoom 容器缩放'),
                closedBuilder: (context, open) => GlassCard(
                  radius: 20,
                  child: GestureDetector(
                    onTap: open,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Zoom 模式',
                            style: AppTextStyle.headline
                                .of(context, emphasized: true),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '点击从卡片缩放展开',
                            style: AppTextStyle.subheadline.of(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Section(
          title: '高性能长列表（PrismListView）',
          caption: '快速滚动时跳过不可见项布局计算，保持高帧率',
        ),
        const SizedBox(height: 8),
        GroupCard(
          children: List.generate(
            40,
            (index) => TapRow(
              title: Text('展示列表项 #${index + 1}'),
              subtitle: const Text('固定行高与连续圆角分组，滚动流畅不掉帧'),
              trailing: const GlyphIcon(Glyphs.chevronForward),
              onTap: () {},
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailShowcasePage extends StatelessWidget {
  const _DetailShowcasePage({required this.mode});
  final String mode;

  @override
  Widget build(BuildContext context) {
    final loading = ValueNotifier<bool>(false);
    return PrismScaffold(
      backgroundColor: const Color(0x00000000),
      bar: ScaffoldBar(
        isCompact: false,
        listenable: loading,
        loading: loading,
        backgroundColor: const Color(0x00000000),
        builder: (context) => AppBar(
          leading: AppBarActionButton(
            data: IconButtonData(
              glyph: Glyphs.chevronBack,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          title: Text(mode),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: GlassCard(
            radius: 24,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '二级详情页',
                    style: AppTextStyle.title2.of(context, emphasized: true),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '可以从屏幕左侧边缘向右滑动返回，体验 prism_ui 的高帧率侧滑返回手势。',
                    style: AppTextStyle.body.of(context),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('返回上一页'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

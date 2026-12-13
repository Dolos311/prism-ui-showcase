import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

class ListsRoutesPage extends StatelessWidget {
  const ListsRoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PrismListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        SectionHeader(
          title: const Text('OpenContainer 路由转场'),
          caption: const Text('支持 Push 侧滑与 Zoom 缩放两种容器展开方式'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OpenContainer(
                transition: OpenContainerTransition.push,
                openBuilder: (context) => const _DetailShowcasePage(mode: 'Push 侧滑转场'),
                closedBuilder: (context, open) => LiquidGlass(
                  borderRadius: BorderRadius.circular(20),
                  child: GestureDetector(
                    onTap: open,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Push 模式', style: context.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text('点击展开二级页', style: context.textTheme.bodySmall),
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
                openBuilder: (context) => const _DetailShowcasePage(mode: 'Zoom 容器缩放'),
                closedBuilder: (context, open) => LiquidGlass(
                  borderRadius: BorderRadius.circular(20),
                  child: GestureDetector(
                    onTap: open,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Zoom 模式', style: context.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text('点击从卡片缩放展开', style: context.textTheme.bodySmall),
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
        SectionHeader(
          title: const Text('高性能长列表（SliverPrismList）'),
          caption: const Text('快速滚动时跳过不可见项布局计算，保持高帧率'),
        ),
        const SizedBox(height: 8),
        ListGroup(
          children: List.generate(
            40,
            (index) => ListRow(
              title: Text('展示列表项 #${index + 1}'),
              subtitle: const Text('固定行高与连续圆角分组，滚动流畅不掉帧'),
              trailing: const Icon(Glyphs.chevronForward),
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
    return PrismScaffold(
      appBar: AppBar(
        title: Text(mode),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: LiquidGlass(
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('二级详情页', style: context.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    '可以从屏幕左侧边缘向右滑动返回，体验 prism_ui 的高帧率侧滑返回手势。',
                    style: context.textTheme.bodyMedium,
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

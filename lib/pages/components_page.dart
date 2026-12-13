import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

class ComponentsPage extends StatefulWidget {
  const ComponentsPage({super.key});

  @override
  State<ComponentsPage> createState() => _ComponentsPageState();
}

class _ComponentsPageState extends State<ComponentsPage> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _selectedChips = {'玻璃折射', '弹簧物理'};
  bool _showSkeleton = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PrismListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        SectionHeader(
          title: const Text('输入与筛选标签'),
          caption: const Text('纯自研输入框、搜索栏与多选 Chip'),
        ),
        const SizedBox(height: 8),
        SearchField(
          controller: _searchController,
          placeholder: '搜索展示组件（仅本地交互）',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['玻璃折射', '弹簧物理', '超椭圆圆角', '纯色主题', '无 Material']
              .map(
                (label) => Chip(
                  label: Text(label),
                  selected: _selectedChips.contains(label),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedChips.add(label);
                      } else {
                        _selectedChips.remove(label);
                      }
                    });
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('弹窗、菜单与表单（Overlays）'),
          caption: const Text('体验从触发点生长展开的弹窗与嵌套子菜单弹簧动画'),
        ),
        const SizedBox(height: 8),
        ListGroup(
          children: [
            ListRow(
              title: const Text('底部吸附表单（Sheet）'),
              subtitle: const Text('支持物理手势拖拽与档位吸附'),
              trailing: const Icon(Glyphs.chevronForward),
              onTap: () => _openDemoSheet(context),
            ),
            ListRow(
              title: const Text('触发点生长弹窗（Dialog）'),
              subtitle: const Text('从点击位置平滑放大弹出'),
              trailing: const Icon(Glyphs.chevronForward),
              onTap: () => _openDemoDialog(context),
            ),
            ListRow(
              title: const Text('多级弹簧弹出菜单（PopupMenu）'),
              subtitle: const Text('支持嵌套子菜单展开与父菜单退缩动效'),
              trailing: PopupMenuButton<String>(
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'glass', child: Text('液态玻璃模式')),
                  const PopupMenuItem(value: 'motion', child: Text('弹簧阻尼曲线')),
                  const PopupMenuItem(value: 'theme', child: Text('单色动态主题')),
                ],
                onSelected: (_) {},
                child: const TonalButton(
                  onPressed: null,
                  child: Text('打开菜单'),
                ),
              ),
            ),
            ListRow(
              title: const Text('横幅提示（Banner）'),
              trailing: TonalButton(
                onPressed: () => _showDemoBanner(context),
                child: const Text('弹出'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: const Text('加载态与骨架屏（Skeleton）'),
          caption: const Text('切换查看内置加载指示器与骨架屏闪烁'),
        ),
        const SizedBox(height: 8),
        ListGroup(
          children: [
            ListRow(
              title: const Text('显示骨架屏预览'),
              trailing: Switch(
                value: _showSkeleton,
                onChanged: (v) => setState(() => _showSkeleton = v),
              ),
            ),
            if (_showSkeleton)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Skeleton(height: 20, width: 180),
                    SizedBox(height: 10),
                    Skeleton(height: 14, width: double.infinity),
                    SizedBox(height: 8),
                    Skeleton(height: 14, width: 240),
                  ],
                ),
              )
            else
              const ListRow(
                title: Text('加载指示器（LoadingIndicator）'),
                trailing: LoadingIndicator(),
              ),
          ],
        ),
      ],
    );
  }

  void _openDemoSheet(BuildContext context) {
    showPrismSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Prism Sheet 底部表单', style: context.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              '向下拖拽此面板，可以体验 prism_ui 的阻尼跟随与弹性关闭手势。',
              style: context.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('关闭面板'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDemoDialog(BuildContext context) {
    showPrismDialog(
      context: context,
      builder: (context) => PrismDialog(
        title: const Text('Prism Alert 弹窗'),
        content: const Text('纯底层 Widget 实现的 iOS 风格弹窗，无 Material/Cupertino 依赖。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('了解'),
          ),
        ],
      ),
    );
  }

  void _showDemoBanner(BuildContext context) {
    showPrismBanner(
      context: context,
      message: const Text('这是一条 Prism UI 顶部横幅提示'),
    );
  }
}

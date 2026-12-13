import 'package:flutter/widgets.dart';
import 'package:prism_ui/icons/icons.dart';
import 'package:prism_ui/prism_ui.dart';

import '../showcase_widgets.dart';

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
    return PageList(
      children: [
        const Section(
          title: '输入与筛选标签',
          caption: '纯自研输入框、搜索栏与多选 Chip',
        ),
        const SizedBox(height: 8),
        SearchField(
          controller: _searchController,
          hintText: '搜索展示组件（仅本地交互）',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['玻璃折射', '弹簧物理', '超椭圆圆角', '纯色主题', '无 Material']
              .map(
                (label) => Chip(
                  label: label,
                  selected: _selectedChips.contains(label),
                  onPressed: () {
                    setState(() {
                      if (_selectedChips.contains(label)) {
                        _selectedChips.remove(label);
                      } else {
                        _selectedChips.add(label);
                      }
                    });
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        const Section(
          title: '弹窗、菜单与表单（Overlays）',
          caption: '体验从触发点生长展开的弹窗与嵌套子菜单弹簧动画',
        ),
        const SizedBox(height: 8),
        GroupCard(
          children: [
            TapRow(
              title: const Text('底部吸附表单（Sheet）'),
              subtitle: const Text('支持物理手势拖拽与档位吸附'),
              trailing: const GlyphIcon(Glyphs.chevronForward),
              onTap: () => _openDemoSheet(context),
            ),
            TapRow(
              title: const Text('触发点生长弹窗（Dialog）'),
              subtitle: const Text('从点击位置平滑放大弹出'),
              trailing: const GlyphIcon(Glyphs.chevronForward),
              onTap: () => _openDemoDialog(context),
            ),
            ListRow(
              title: const Text('多级弹簧弹出菜单（PopupMenu）'),
              subtitle: const Text('支持嵌套子菜单展开与父菜单退缩动效'),
              trailing: PopupAnchor(
                targetBuilder: (open) => TonalButton(
                  onPressed: open,
                  label: '打开菜单',
                ),
                popupBuilder: (context) => PopupMenu(
                  items: [
                    PopupMenuItem(
                      label: '液态玻璃模式',
                      onPressed: () {},
                      subItems: [
                        PopupMenuItem(label: '关闭', onPressed: () {}),
                        PopupMenuItem(label: '标准玻璃', onPressed: () {}),
                        PopupMenuItem(label: '增强透镜', onPressed: () {}),
                      ],
                    ),
                    PopupMenuItem(label: '弹簧阻尼曲线', onPressed: () {}),
                    PopupMenuItem(label: '单色动态主题', onPressed: () {}),
                  ],
                ),
              ),
            ),
            ListRow(
              title: const Text('横幅提示（Banner）'),
              trailing: TonalButton(
                onPressed: () => _showDemoBanner(context),
                label: '弹出',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Section(
          title: '加载态与骨架屏（Skeleton）',
          caption: '切换查看内置加载指示器与骨架屏闪烁',
        ),
        const SizedBox(height: 8),
        GroupCard(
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
                    SkeletonPill(height: 20, width: 180),
                    SizedBox(height: 10),
                    SkeletonPill(height: 14, width: double.infinity),
                    SizedBox(height: 8),
                    SkeletonPill(height: 14, width: 240),
                  ],
                ),
              )
            else
              const ListRow(
                title: Text('加载指示器（ActivityIndicator）'),
                trailing: ActivityIndicator(),
              ),
          ],
        ),
      ],
    );
  }

  void _openDemoSheet(BuildContext context) {
    showSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prism Sheet 底部表单',
              style: AppTextStyle.headline.of(context, emphasized: true),
            ),
            const SizedBox(height: 8),
            Text(
              '向下拖拽此面板，可以体验 prism_ui 的阻尼跟随与弹性关闭手势。',
              style: AppTextStyle.body.of(context),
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
    showFloatingDialog(
      context: context,
      child: AlertDialog(
        title: 'Prism Alert 弹窗',
        child: const Text('纯底层 Widget 实现的 iOS 风格弹窗，无 Material/Cupertino 依赖。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('了解'),
          ),
        ],
      ),
    );
  }

  void _showDemoBanner(BuildContext context) {
    BannerHost.maybeOf(context)?.show('这是一条 Prism UI 顶部横幅提示');
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

/// Minimal [UiLocalizations] implementation required by [PrismApp].
class ShowcaseUiLocalizations extends UiLocalizations {
  const ShowcaseUiLocalizations();

  static const LocalizationsDelegate<UiLocalizations> delegate =
      _ShowcaseUiLocalizationsDelegate();

  @override
  String get ok => '确定';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get close => '关闭';

  @override
  String get back => '返回';

  @override
  String get search => '搜索';

  @override
  String get clear => '清除';

  @override
  String get copy => '复制';

  @override
  String get paste => '粘贴';

  @override
  String get cut => '剪切';

  @override
  String get selectAll => '全选';

  @override
  String get more => '更多';

  @override
  String get delete => '删除';

  @override
  String get edit => '编辑';

  @override
  String get done => '完成';

  @override
  String get empty => '暂无内容';

  @override
  String get loading => '加载中…';
}

class _ShowcaseUiLocalizationsDelegate
    extends LocalizationsDelegate<UiLocalizations> {
  const _ShowcaseUiLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<UiLocalizations> load(Locale locale) =>
      SynchronousFuture<UiLocalizations>(const ShowcaseUiLocalizations());

  @override
  bool shouldReload(_ShowcaseUiLocalizationsDelegate old) => false;
}

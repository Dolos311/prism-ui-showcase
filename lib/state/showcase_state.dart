import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

enum PresetWallpaper {
  auroraMesh('极光网格', '高饱和渐变，适合测试边缘折射'),
  sunsetPrism('日落棱镜', '暖色光斑与斜向几何块'),
  cyberGrid('霓虹矩阵', '高对比度线条，最易看出玻璃扭曲'),
  deepOcean('深海焦散', '深邃冷色调，适合深色玻璃质感'),
  monoWaves('极简波纹', '黑白灰几何，测试纯色通透度');

  const PresetWallpaper(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

class ShowcaseState extends ChangeNotifier {
  PresetWallpaper _preset = PresetWallpaper.auroraMesh;
  File? _customWallpaper;
  double _wallpaperBlur = 0.0;
  double _wallpaperDim = 0.12;

  Color _seedColor = const Color(0xFF007AFF);
  ColorStyle _colorStyle = ColorStyle.vivid;
  Brightness _brightness = Brightness.dark;
  bool _liquidGlassEnabled = true;
  bool _ultraGlass = true;

  PresetWallpaper get preset => _preset;
  File? get customWallpaper => _customWallpaper;
  double get wallpaperBlur => _wallpaperBlur;
  double get wallpaperDim => _wallpaperDim;

  Color get seedColor => _seedColor;
  ColorStyle get colorStyle => _colorStyle;
  Brightness get brightness => _brightness;
  bool get liquidGlassEnabled => _liquidGlassEnabled;
  bool get ultraGlass => _ultraGlass;

  void selectPreset(PresetWallpaper value) {
    _preset = value;
    _customWallpaper = null;
    notifyListeners();
  }

  void setCustomWallpaper(File file) {
    _customWallpaper = file;
    notifyListeners();
  }

  void clearCustomWallpaper() {
    _customWallpaper = null;
    notifyListeners();
  }

  void setWallpaperBlur(double value) {
    _wallpaperBlur = value;
    notifyListeners();
  }

  void setWallpaperDim(double value) {
    _wallpaperDim = value;
    notifyListeners();
  }

  void setSeedColor(Color color) {
    _seedColor = color;
    notifyListeners();
  }

  void setColorStyle(ColorStyle style) {
    _colorStyle = style;
    notifyListeners();
  }

  void setBrightness(Brightness value) {
    _brightness = value;
    notifyListeners();
  }

  void setLiquidGlassEnabled(bool value) {
    _liquidGlassEnabled = value;
    notifyListeners();
  }

  void setUltraGlass(bool value) {
    _ultraGlass = value;
    notifyListeners();
  }
}

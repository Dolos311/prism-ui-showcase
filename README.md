# Prism UI Showcase (Android)

基于 [`chen08209/prism_ui`](https://github.com/chen08209/prism_ui) 构建的纯展示型 Flutter Android 应用，包含自定义壁纸背景（支持相册选图 + 5 套内置高对比度动态几何/极光壁纸）、三档液态玻璃效果切换、4 种 `ColorStyle` 主题风格、浅色/深色模式，以及全部核心组件与弹簧物理动效展示。

> 本项目不含任何代理、网络请求或实际业务逻辑，仅用于 UI、液态玻璃与动画效果预览。

## 构建前准备

- **Flutter SDK**：`>= 3.47.0`（Dart SDK `>= 3.10.0`）
- **渲染后端**：请确保 Android 端启用 **Impeller**（Flutter 3.47+ 默认启用，勿在 `AndroidManifest.xml` 中关闭 `EnableImpeller`），否则 `liquid_glass.frag` 着色器无法发挥最佳折射效果。

## 快速构建步骤

1. 解压后进入项目目录：
   ```bash
   cd prism_ui_showcase
   ```
2. 补齐当前本机 Flutter 版本对应的 Android Gradle Wrapper（推荐执行一次）：
   ```bash
   flutter create . --platforms=android
   ```
3. 获取依赖：
   ```bash
   flutter pub get
   ```
4. 运行或打包 APK：
   ```bash
   # 真机调试运行
   flutter run

   # 构建 Release APK
   flutter build apk --release
   ```

## 说明与排错提示

- 若本地 `prism_ui` `0.1.3` 版本中个别方法签名（如 `UiLocalizations` 的抽象 getter 或 `LiquidGlassScope` 枚举名）有小幅调整，按 IDE 提示补全对应 getter 即可；所有组件结构均依据 `prism_ui ^0.1.3` 公开 API 编写。
- 如需在真机上体验相册自定义壁纸，首次点击「从相册选择壁纸」时系统会调起 Android Photo Picker（无需额外存储权限）。

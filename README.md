# Flutter 待办事项测试APP

一个基于Flutter开发的简单待办事项Android应用，支持在GitHub Codespaces云端环境中开发和构建。

## 功能特性

- ✅ 添加新的待办事项
- ✅ 标记任务为已完成/未完成
- ✅ 删除任务（点击删除按钮或左滑）
- ✅ 任务统计（总数/已完成数）
- ✅ Material Design 3 界面风格

## 在GitHub Codespaces中打开

### 前提条件
- 一个GitHub账号
- GitHub Codespaces已启用（免费账户每月有120小时额度）

### 步骤

1. **创建GitHub仓库**
   ```bash
   # 在本地初始化git仓库
   git init
   git add .
   git commit -m "初始化Flutter待办事项APP"
   
   # 在GitHub上创建新仓库后关联
   git remote add origin https://github.com/你的用户名/todo_app.git
   git branch -M main
   git push -u origin main
   ```

2. **在Codespaces中打开**
   - 打开你的GitHub仓库页面
   - 点击绿色的 **"Code"** 按钮
   - 切换到 **"Codespaces"** 标签
   - 点击 **"Create codespace on main"**
   - 等待环境构建完成（首次约3-5分钟）

3. **环境就绪后**
   Codespaces会自动执行：
   - 安装Flutter SDK
   - 配置Android SDK
   - 运行 `flutter pub get`
   - 安装VS Code Flutter插件

## 开发命令

在Codespaces终端中执行以下命令：

```bash
# 获取依赖
flutter pub get

# 运行测试
flutter test

# 构建Android APK（调试版）
flutter build apk --debug

# 构建Android APK（发布版）
flutter build apk --release

# 查看Flutter环境信息
flutter doctor -v
```

## 获取APK文件

构建完成后，APK文件位于：
```
build/app/outputs/flutter-apk/app-debug.apk    # 调试版
build/app/outputs/flutter-apk/app-release.apk   # 发布版
```

### 下载APK到本地
在Codespaces中右键点击APK文件 → 选择 **"Download"** 即可下载到电脑，然后传输到Android手机安装。

## 项目结构

```
todo_app/
├── .devcontainer/          # Codespaces云端环境配置
│   ├── devcontainer.json   # 开发容器配置
│   └── Dockerfile          # Docker镜像定义（Flutter + Android SDK）
├── android/                # Android平台配置
│   ├── app/
│   │   ├── build.gradle     # 应用级构建配置
│   │   └── src/main/
│   │       ├── AndroidManifest.xml
│   │       └── kotlin/.../MainActivity.kt
│   ├── build.gradle        # 项目级构建配置
│   ├── gradle.properties
│   └── settings.gradle
├── lib/
│   └── main.dart           # 应用主代码（待办事项功能）
├── test/
│   └── widget_test.dart    # 单元测试
├── pubspec.yaml            # 项目依赖配置
├── analysis_options.yaml   # 代码分析配置
└── README.md               # 本文件
```

## 技术栈

- **框架**: Flutter 3.x (Dart)
- **最低Android版本**: API 21 (Android 5.0)
- **目标Android版本**: API 34 (Android 14)
- **云端IDE**: GitHub Codespaces
- **UI风格**: Material Design 3

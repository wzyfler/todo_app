FROM ghcr.io/cirruslabs/flutter:stable

# 安装Android SDK构建工具
RUN sdkmanager --sdk_root=/opt/android-sdk "platform-tools" "platforms;android-34" "build-tools;34.0.0"

# 设置环境变量
ENV ANDROID_SDK_ROOT=/opt/android-sdk
ENV ANDROID_HOME=/opt/android-sdk
ENV PATH="$PATH:$ANDROID_HOME/platform-tools"

# 接受Android SDK许可
RUN yes | sdkmanager --sdk_root=/opt/android-sdk --licenses || true

# 安装Git（用于flutter pub）
RUN apt-get update && apt-get install -y git curl unzip && rm -rf /var/lib/apt/lists/*

# 验证Flutter安装
RUN flutter doctor -v

# 设置工作目录
WORKDIR /workspace

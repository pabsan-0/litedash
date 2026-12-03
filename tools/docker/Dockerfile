# LiteDash in a box: JDK, Android SDK and the emulator, all inside the image.
# The project, Gradle cache and AVD live in mounts, so deleting the image and volumes leaves nothing behind.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    ANDROID_HOME=/opt/android-sdk \
    ANDROID_SDK_ROOT=/opt/android-sdk \
    ANDROID_USER_HOME=/android-home \
    ANDROID_AVD_HOME=/android-home/avd \
    GRADLE_USER_HOME=/gradle-home \
    PATH=/opt/android-sdk/cmdline-tools/latest/bin:/opt/android-sdk/platform-tools:/opt/android-sdk/emulator:$PATH

RUN apt-get update && apt-get install -y --no-install-recommends \
      openjdk-17-jdk-headless curl unzip ca-certificates \
      libx11-6 libx11-xcb1 libxcb1 libxcb-dri3-0 libxcb-xfixes0 libxcb-icccm4 \
      libxcb-image0 libxcb-keysyms1 libxcb-render-util0 libxcb-shape0 libxcb-xinerama0 \
      libxkbcommon0 libxrandr2 libxcomposite1 libxcursor1 libxdamage1 libxi6 libxtst6 \
      libxfixes3 libxrender1 libxext6 libnss3 libglu1-mesa libpulse0 libasound2t64 \
      libgbm1 libegl1 libgles2 libvulkan1 libpng16-16t64 libxkbfile1 libxcb-cursor0 \
      libsm6 fontconfig fonts-dejavu-core tzdata \
    && rm -rf /var/lib/apt/lists/*

# cmdline-tools is the only SDK downloader; sdkmanager brings the rest.
RUN mkdir -p $ANDROID_HOME/cmdline-tools \
 && curl -fsSL -o /tmp/tools.zip https://dl.google.com/android/repository/commandlinetools-linux_latest.zip \
 && unzip -q /tmp/tools.zip -d $ANDROID_HOME/cmdline-tools \
 && mv $ANDROID_HOME/cmdline-tools/cmdline-tools $ANDROID_HOME/cmdline-tools/latest \
 && rm /tmp/tools.zip

RUN yes | sdkmanager --licenses >/dev/null \
 && sdkmanager \
      "platforms;android-37.0" \
      "build-tools;37.0.0" \
      "platform-tools" \
      "emulator" \
      "system-images;android-36;google_apis;x86_64"

WORKDIR /work

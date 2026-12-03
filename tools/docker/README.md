# LiteDash dev container

JDK 17, Android SDK 37 and an emulator inside one image. The project, Gradle cache and AVD are mounted, so deleting the
image and volumes removes the whole toolchain.

Requirements: Docker, `/dev/kvm` and (for the emulator window) X11.

## Build and run

```bash
docker build -t litedash-dev tools/docker
tools/docker/run.sh
```

`run.sh` builds the image the first time and mounts:

- the repo at `/work`;
- `litedash-gradle` at `/gradle-home`;
- `litedash-android` at `/android-home` (AVD and adb keys).

## Test and install inside

```bash
avdmanager create avd -n litedash \
  -k "system-images;android-36;google_apis;x86_64" -d pixel_tablet --force
emulator -avd litedash -no-snapshot -no-audio -gpu swiftshader_indirect -skin 1024x600 &
adb wait-for-device
adb shell wm size 1024x600
adb shell wm density 160
./gradlew testPlayDebugUnitTest
./gradlew installPlayDebug
adb shell am start -n com.irvingguerra.litedash/.MainActivity
```

Without X11, use `-no-window` and take screenshots from the host:

```bash
adb exec-out screencap -p > /work/screen.png
```

If the window cannot connect to the X server: `xhost +local:root` before `run.sh` and `xhost -local:root` when done.

## Delete everything

```bash
docker volume rm litedash-gradle litedash-android
docker rmi litedash-dev
docker builder prune
```

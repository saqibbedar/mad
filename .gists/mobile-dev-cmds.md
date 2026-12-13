# Mobile SDK & USB Setup Guide (No Android Studio)

1. **Enable USB debugging on your phone**
   - Go to **Settings → About device → Version** and tap **Build number** 7 times.
   - Go to **Settings → Additional settings (or System settings) → Developer options**.
   - Enable **USB debugging**, plug in via USB (set mode to **File transfer**), and tap **Allow** on the USB debugging popup.
   - Verify your device is detected:
     ```bash
     adb devices
     ```
   - *(Optional, if `adb devices` is empty on Ubuntu for OnePlus `2a70`)*:
     ```bash
     echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="2a70", MODE="0666", GROUP="plugdev"' | sudo tee /etc/udev/rules.d/51-android.rules
     sudo udevadm control --reload-rules && sudo udevadm trigger
     adb kill-server && adb start-server && adb devices
     ```

2. **Install OpenJDK 17 & Android SDK Command-line Tools**
   ```bash
   sudo apt update
   sudo apt install -y openjdk-17-jdk unzip wget
   mkdir -p ~/Android/Sdk/cmdline-tools
   cd /tmp
   wget https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
   unzip commandlinetools-linux-11076708_latest.zip -d ~/Android/Sdk/cmdline-tools
   mv ~/Android/Sdk/cmdline-tools/cmdline-tools ~/Android/Sdk/cmdline-tools/latest
   ```

3. **Set environment variables in `~/.bashrc`**
   ```bash
   cat << 'EOF' >> ~/.bashrc
   export JAVA_HOME="/usr/lib/jvm/java-17-openjdk-amd64"
   export ANDROID_HOME="$HOME/Android/Sdk"
   export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools"
   EOF
   source ~/.bashrc
   ```

4. **Configure Flutter for Android**
   ```bash
   flutter config --enable-android
   flutter config --android-sdk ~/Android/Sdk
   ```

5. **Install required SDK packages & accept licenses**
   ```bash
   sdkmanager "platform-tools" "platforms;android-35" "build-tools;35.0.0"
   flutter doctor --android-licenses
   ```

6. **Generate the `android/` folder in your project**
   ```bash
   cd /mnt/storage/dev/ai-ml/main/mad/term-project
   flutter create --platforms=android .
   ```

7. **Verify setup & run the application on your phone**
   ```bash
   flutter doctor
   flutter devices
   flutter run -d <your-device-id>
   ```

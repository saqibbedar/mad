# Phone Screen Mirroring on Desktop (`scrcpy` + `adb`)

Mirror and control your physical Android phone on your Ubuntu desktop like an emulator.

1. **Install all required dependencies on Ubuntu**
   ```bash
   sudo apt update && sudo apt install -y adb scrcpy
   ```
   *(If you want the newest `scrcpy` version with all build/runtime dependencies instead of the apt package, you can alternatively install via snap: `sudo snap install scrcpy`.)*

2. **Enable USB debugging on your phone**
   - Go to **Settings → About device → Version** and tap **Build number** 7 times.
   - Go to **Settings → Additional settings (or System settings) → Developer options**.
   - Enable **USB debugging**.
   - Plug the phone in via USB (set USB mode to **File transfer**) and tap **Allow** on the **"Allow USB debugging?"** popup.

3. **Verify `adb` detects your phone**
   ```bash
   adb devices
   ```
   You should see `<device-id>   device` (e.g., `3314a2c7   device`).

   *(Optional, if `adb devices` is empty on Ubuntu for OnePlus `2a70`)*:
   ```bash
   echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="2a70", MODE="0666", GROUP="plugdev"' | sudo tee /etc/udev/rules.d/51-android.rules
   sudo udevadm control --reload-rules && sudo udevadm trigger
   adb kill-server && adb start-server && adb devices
   ```

4. **Start mirroring your phone on the desktop**
   ```bash
   scrcpy
   ```
   - If multiple devices are connected, pass the serial:
     ```bash
     scrcpy -s 3314a2c7
     ```
   - Recommended for development (keeps phone awake and turns off the phone's physical screen):
     ```bash
     scrcpy --stay-awake --turn-screen-off
     ```

5. **Use alongside Flutter**
   - **Terminal 1 (Mirror window):**
     ```bash
     scrcpy --stay-awake --turn-screen-off
     ```
   - **Terminal 2 (Run Flutter app on the phone):**
     ```bash
     cd /mnt/storage/dev/ai-ml/main/mad/term-project
     flutter run -d 3314a2c7
     ```
   - Press `r` (hot reload) or `R` (hot restart) in Terminal 2 and watch the UI update in the `scrcpy` window.

6. **Handy `scrcpy` shortcuts**
   - `Alt + F` — Toggle fullscreen
   - `Alt + O` — Turn phone screen off (keep mirroring)
   - `Alt + Shift + O` — Turn phone screen back on
   - `Ctrl + C` in terminal — Stop `scrcpy`

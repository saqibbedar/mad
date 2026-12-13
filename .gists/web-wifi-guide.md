# Flutter Web Preview Over Wi-Fi Guide

1. **Enable web support in Flutter**
   ```bash
   flutter config --enable-web
   ```

2. **Add web platform files to your project**
   ```bash
   cd /mnt/storage/dev/ai-ml/main/mad/term-project
   flutter create --platforms=web .
   ```

3. **Find your Ubuntu machine's local IP address**
   ```bash
   hostname -I
   ```

4. **Start Flutter's web server on your local network**
   ```bash
   flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
   ```

5. **Open the app on your phone**
   - Make sure your phone and PC are on the **same Wi-Fi network**.
   - Open your phone's browser and go to:
     ```text
     http://<your-ubuntu-ip>:8080
     ```

# Easacc Technical Task - Flutter Application

This mobile application was developed as a technical assessment for **Easacc**. It implements a secure authentication flow, dynamic web view configuration, and hardware integration for Bluetooth device discovery.

## 📱 Features Implementation

### 1. Social Authentication
* **Google Sign-In:** Integrated secure login using Firebase Authentication.

### 2. Settings & Configuration
* **Dynamic URL Input:** Allows users to input a web URL to be rendered in the WebView page.
* **Smart Validation:** The input field includes strict validation logic:
    * **Site Start Check:** The URL must start with `https://` to ensure security.
    * **Empty Check:** The field cannot be left empty.
* **Bluetooth Scanner:** Scans for available Bluetooth devices and printers.
* **Device Interaction:** Displays a list of discovered devices. Tapping a device triggers a **Snackbar** confirming the selection with the device name.

### 3. Web View Integration
* Displays the website configured by the user in the settings page, utilizing the `webview_flutter` package.

## 🛠️ Packages Used

* `webview_flutter`: For rendering web content.
* `flutter_bluetooth_printer`: For scanning and handling Bluetooth devices.
* `firebase_auth` & `google_sign_in`: For authentication handling.

## ⚠️ Note on Printing
The Bluetooth scanning, listing, and selection logic are fully functional and tested. The **print command logic** is also implemented in the code; however, it was not verified on a physical thermal printer due to hardware unavailability during development.

## 🎥 Application Demo
You can watch the full application run and feature demonstration here:
**https://drive.google.com/drive/folders/1m3oMvpbwT5gTYKj9Qlk0W6he7i6OIqhV**

---
**Developed by:** Zakaria

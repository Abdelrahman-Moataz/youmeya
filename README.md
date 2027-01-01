# Youmeya (يومية)

Home-services booking app built with Flutter. A customer picks a service
(normal cleaning, deep cleaning, dry cleaning, dry cleaning and iron, packages
and moves, furniture cleaning), sets the hours, date, time and address, and
providers send price bids the customer can accept.

- **Web:** https://abdelrahman-moataz.github.io/youmeya/
- **Android APK:** [youmeya.apk](https://github.com/Abdelrahman-Moataz/youmeya/releases/download/apk-latest/youmeya.apk)

The web build asks for an email and password; for a new account, any address
works and the form takes a few seconds.

## Screenshots

<p align="center">
  <img src="docs/login.png" width="240" alt="Login screen">
  <img src="docs/home.png" width="240" alt="Home screen with the service tiles">
  <img src="docs/profile.png" width="240" alt="Profile screen">
</p>

## Tech

- Flutter, with the Android app and the web build coming from the same code
- Firebase Auth for sign-in
- Cloud Firestore for the service catalogue, cart, saved addresses, orders and
  bids
- Cloud Functions (Node.js) as a store proxy, so the store credentials stay on
  the server
- GitHub Actions builds the web bundle into `gh-pages` and the release APK

The app's interface is in English; the name and the splash tagline are in
Arabic.

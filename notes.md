# Qadiyati - Notes

Things the team should understand and be ready to explain.

## Key ideas in simple words
- **Firebase Authentication** stores emails and passwords. We never store passwords ourselves.
- **Firestore** is an online database of *collections* (folders) holding *documents* (records).
- **uid** is the unique ID Firebase gives each user. It links a user to their cart and orders.
- **Stream** is live data: when Firestore changes, the app updates by itself.
- **Provider** holds data and tells screens to redraw when it changes.
- **Security rules** run on Google's servers. Hiding the admin button is not security; rules are.

## Why we chose this (likely questions)
- **Why no Firebase Storage?** The assignment says "if needed". Storage now requires the paid
  Blaze plan with a billing card, so sample images ship inside the app and admins can paste an image URL.
- **Why does search run inside the app?** Firestore has no full-text search. Our catalog is
  small, so we load it and filter in Dart.
- **Why copy the price into the order?** A receipt must not change when the shop changes a price.
- **How is an order placed safely?** Creating the order and emptying the cart are one *batch*:
  both happen or neither does.
- **How is the average rating calculated?** From the product's reviews when its page opens.

- **Why does login say "Wrong email or password"?** Saying which one is wrong would tell a
  stranger that the email has an account. Forgot password says "If this email has an account"
  for the same reason. Sign up does say when an email is already used, so people know to log in.
- **Can two accounts use one email?** No. Firebase Authentication refuses the second sign up.

- **Why `ListView.builder` and `GridView.builder`?** They only create the items near the screen,
  so long lists stay fast. Forms and Profile are short, so they use a normal list.
- **Where is `SafeArea`?** Around screens that have no bottom bar, so nothing sits under the
  camera or the gesture line. On the main tabs, AppBar and NavigationBar already do this.
- **Do we verify emails?** Not yet. `sendEmailVerification()` after sign up would be the next step.

## Where to find things in the code
| Question | File |
|---|---|
| How do login and sign up work? | `screens/login_screen.dart`, `services/auth_service.dart` |
| How does Forgot password work? | `screens/forgot_password_screen.dart`, `sendPasswordReset` in `services/auth_service.dart` |
| Where are search and filter? | `filterProducts` in `models/product.dart` |
| How is the cart saved? | `services/shop_service.dart` |
| How is an order placed? | `placeOrder` in `services/shop_service.dart` |
| Where is the 70% donation? | `donationRate` in `helpers.dart` |
| How does the passport work? | `passportCities` in `models/shop_order.dart` |
| How does the loading screen work? | `StartScreen` in `main.dart`, `screens/splash_screen.dart` |
| How does Contact us work? | `screens/contact_screen.dart`, `services/contact_service.dart` |
| How is data protected? | `firestore.rules` |

`sample_data.dart` is only a starting catalog. The admin uploads it once with "Load sample
products"; after that the app always reads products from Firestore.

## Firebase setup (once, on Windows)
1. Create the project at https://console.firebase.google.com and stay on the free Spark plan.
2. Authentication -> Sign-in method -> enable Email/Password.
3. Firestore Database -> Create database -> production mode.
4. Firestore -> Rules: paste `firestore.rules` and publish.
5. In the project folder, in PowerShell:
   `npm install -g firebase-tools`, `firebase login`,
   `dart pub global activate flutterfire_cli`,
   `dart pub global run flutterfire_cli:flutterfire configure --platforms=android`
6. Sign up in the app, then in Firestore open `users/<your id>` and change `role` to `admin`.
7. In the app: Profile -> Admin -> Load sample products.

## Known limits (say these honestly)
- The app calculates the order total. A real shop would recalculate it on a server.
- The donation is simulated. The app must say so; no money is collected.
- Payment is cash on delivery only.

## Content rules
- Product stories must be factually correct. Check each one against a reliable source.
- Use only images we made or have permission to use. The sample illustrations and app icon
  were drawn for this project.

## Setup facts
- Build and run on **Windows** (Android Studio, Windows Flutter), not inside WSL.
- Flutter 3.47.5 (stable), Dart 3.13.4.
- Demo on a real Android phone (tested by the team), with a 64-bit (x86_64) emulator as backup.
  Old 32-bit emulators cannot run the app.
- Teammates: clone the repo, then run `flutter pub get` and `flutter run`. No Firebase setup needed.
- The Firebase keys in this repo only identify our project. `firestore.rules` protects the data.
- This repo is public: never commit signing keys, service account files or passwords.

## Answers from the team
- University project, not an existing store: we create our own sample products and logo.
- The repo owner owns the Firebase project (`qadiyati-2981a`).
- Team of 5. Evaluation: Thursday (assumed 2026-12-24).
- Repo: https://github.com/ZGxED/qadiyati

## Ideas chosen
- **Shop by city**, **heritage passport**, and a **thank-you card** with a 70% donation to Gaza families.

## Ideas not chosen
- **Did you know?** A short heritage fact on Home, stored in Firestore.
- **Tatreez guide:** a small page explaining embroidery patterns, linked from products.

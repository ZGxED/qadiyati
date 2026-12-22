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

## Known limits (say these honestly)
- The app calculates the order total. A real shop would recalculate it on a server.
- The donation is simulated. The app must say so; no money is collected.
- Payment is cash on delivery only.

## Content rules
- Product stories must be factually correct. Check each one against a reliable source.
- Use only images we made or have permission to use, and keep a list of sources here.

## Setup facts
- Build and run on **Windows** (Android Studio, Windows Flutter), not inside WSL.
- Flutter 3.47.5 (stable), Dart 3.13.4.
- Demo on a real Android phone, with the Pixel_5 emulator as backup. Neither is tested yet.
- Firebase CLI and FlutterFire CLI still need installing on Windows.
- This repo is public: never commit signing keys, service account files or passwords.

## Answers from the team
- University project, not an existing store: we create our own sample products and logo.
- No Firebase project exists yet; the repo owner will create and own it.
- Team of 5. Evaluation: Thursday (assumed 2026-12-24).
- Repo: https://github.com/ZGxED/qadiyati

## Ideas waiting for a team decision
- **Shop by city:** each product has a city (Hebron, Nablus, Gaza...) that users can filter by.
- **Heritage passport:** ordering a product from a city adds its stamp to the user's profile.
- **Did you know?** A short heritage fact on Home, stored in Firestore.
- **Thank-you card:** after an order, show the product's story and the order's impact.
- **Tatreez guide:** a small page explaining embroidery patterns, linked from products.

# Qadiyati - Progress

**Now:** the sample products are loaded and a first order was placed on Android with the real
Firebase project. Next: publish the updated `firestore.rules`, send a test message, and finish
checking every feature on Android.

- [x] **Phase 0 - Planning**
- [x] **Phase 1 - Setup:** project, theme and real Firebase project connected; opens on Android
- [ ] **Phase 2 - Authentication:** works in the local walkthrough; still to check on Android
- [ ] **Phase 3 - Products:** works in the local walkthrough; still to check on Android
- [ ] **Phase 4 - Favorites and cart:** works in the local walkthrough; still to check on Android
- [ ] **Phase 5 - Checkout, orders, profile:** works in the local walkthrough; still to check on Android
- [ ] **Phase 6 - Security rules:** 20 checks passed on the local Firebase emulator; not published yet
- [ ] **Phase 7 - Extras:** story, donation, thank-you card, cities, passport, admin work in the local walkthrough; reviews not started
- [ ] **Phase 8 - Polish, testing, APK, demo practice**

## Log
- **2026-12-22** - Idea and scope agreed. Planning files written. No app code yet.
- **2026-12-22** - Questions answered; public GitHub repo created. Evaluation is Thursday.
- **2026-12-22** - Focus set on Gaza, with a simulated 70% donation. App code, sample images
  and security rules written. Code analysis is clean and 6 automated tests pass.
- **2026-12-22** - Android debug build succeeds. An 18-step walkthrough passed in a temporary
  browser copy using the local Firebase emulator. Fixed three small issues: admin could get
  stuck without categories, donation showed "245.00", and a message covered Checkout too long.
- **2026-12-22** - The Pixel_5 emulator uses an old 32-bit image and cannot run the app.
  A new emulator with an x86_64 image is needed as backup for the demo.
- **2026-12-23** - Real Firebase project connected. The app opens on a new 64-bit Android 14
  emulator (Qadiyati_Phone). Only the login screen has been checked there so far.
- **2026-12-23** - Added the loading screen (map of Palestine) and Contact us, with a Messages tab
  for admins. 28 rules checks and 6 tests pass. Both screens open on the emulator; sending a
  message needs the updated rules to be published first.
- **2026-12-24** - The team tested the app on a real phone and it works. Added Forgot password
  (Firebase emails a reset link); still to try with a real email.
- **2026-12-24** - Compared the app with the lectures: long lists now use builders, more screens
  use SafeArea, wide screens show 3 columns, and the password can be shown or hidden. 11 tests
  pass. Added the HTML presentation in `presentation/index.html`.
- **2026-12-24** - Presentation is on GitHub Pages. Reordered so each speaker has all their slides
  in a row.

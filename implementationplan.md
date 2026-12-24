# Qadiyati | قضيتي - Implementation Plan

An Android shopping app about Gaza and its people after the Gaza-Israel war. It offers
clothing, keffiyehs, accessories, bags and art. Every product tells a story, and most of
every order (70%) goes to helping families in Gaza. The donation is simulated for this
university project.

**Rule for the whole project:** if a team member cannot explain a file, it is too complex.

## 1. Decisions

| Topic | Choice | Why |
|---|---|---|
| Platform | Android only | Required for our demo |
| Language | English (the logo may show قضيتي) | Simple to build and present |
| Backend | Firebase Auth + Cloud Firestore | Required |
| State management | `provider` | Easiest common option to explain |
| Product images | One `image` field: a bundled asset path or a web URL | Avoids needing Firebase Storage |
| Payment | Cash on delivery | No real payments in a student project |

### Design
Minimal, modern, premium. Olive green (primary), beige/off-white (background),
Palestinian red (accent: favorites, badges, important actions only).

## 2. Requirements checklist

| Requirement | Where it is met | Phase |
|---|---|---|
| Sign up, login, logout | Login and Register screens, Forgot password, Profile | 2 |
| Input validation | All forms | 2, 5, 7 |
| Home with products | Home screen, from Firestore | 3 |
| Categories | Category chips on Home | 3 |
| Product details | Details screen: image, name, price, description | 3 |
| Search and filter | Search box, category, price sort | 3 |
| Favorites | Heart button and Favorites tab | 4 |
| Cart: add, remove, quantity | Cart tab | 4 |
| Total price | Cart and Checkout | 4 |
| Place orders, order history | Checkout and Orders screens | 5 |
| User profile | Profile tab | 5 |
| Firebase Auth and Firestore | All services | 1-5 |
| Firebase Storage "if needed" | Not needed; see notes.md | - |

### Our extra features
1. **Product story**: a "Story behind this" section on each product.
2. **Gaza family support**: 70% of each order is a *simulated* donation. Checkout shows the split and Profile shows the total.
3. **Thank-you card**: appears after each order with the amount given to families.
4. **Shop by city**: each product is linked to a city in Gaza, and users can filter by it.
5. **Heritage passport**: ordering a product from a city adds its stamp to the profile.
6. **Admin screen**: add, edit and delete products; change an order's status.
7. **Reviews and ratings**: built last, only if time allows.
8. **Loading screen**: a drawing of Palestine with olive branches, poppies, a dove and a heart on Gaza.
9. **Contact us**: customers write to the team; admins read the messages.

## 3. Screens

```
Loading screen (map of Palestine)
   |
Login <-> Register, Forgot password
   |
Main (bottom bar)
   |- Home ------> Product details (story, reviews)
   |- Favorites -> Product details
   |- Cart ------> Checkout -> Thank-you card
   |- Profile ---> My orders, impact total, heritage passport, Contact us
                \-> Admin (admin accounts only): Products | Orders | Messages
```

## 4. Firestore structure

```
users/{uid}                    name, email, role ("customer" | "admin"), createdAt
users/{uid}/cart/{productId}       quantity
users/{uid}/favorites/{productId}  addedAt
categories/{id}                name, order
products/{id}                  name, price, description, story, image, category, city
products/{id}/reviews/{uid}    userName, stars (1-5), comment, createdAt
orders/{id}                    userId, customerName, items[], total, donation, address, phone,
                               status, createdAt
messages/{id}                  userId, name, email, text, createdAt
```

- Cart and favorites live under the user, so they are private and survive closing the app.
- Order `items` copy the product name and price, so old orders stay correct if a price changes.
- Order status: `pending -> shipped -> delivered`.

### Security rules (in words)
- Products, categories, reviews: signed-in users read; only admins change products and categories.
- Cart and favorites: only their owner.
- Reviews: a user can write only their own.
- Orders: a user creates and reads their own; only admins read all or change status.
- Messages: a user sends their own; only admins read them.
- `role`: users can never change it. The first admin is set by hand in the Firebase console.

## 5. Code structure

```
lib/
  main.dart            starts Firebase and the app
  firebase_options.dart  which Firebase project to use (generated)
  theme.dart           colors
  helpers.dart         money, donation and form checks
  sample_data.dart     starting catalog, uploaded once by the admin
  models/              app_user, product, cart_line, shop_order
  services/            auth, product, shop (ONLY place that reads or writes Firebase)
  providers/           user, product, shop (keep live data for the screens)
  screens/             one file per screen
  widgets/             parts used by several screens
```

Data always flows the same way: **Screen -> Provider -> Service -> Firebase**.

## 6. Phases

Each phase ends with the app running on Android and its check passing.

| # | Build | Check |
|---|---|---|
| 0 | Planning files, open questions | Team agrees on this plan |
| 1 | Flutter project, Firebase connection, theme | App opens on Android with Firebase started |
| 2 | Register, login, logout, validation | New user appears in Firebase console; bad input is rejected |
| 3 | Home, categories, details, search, filter, sample products | Editing a price in the console changes it in the app |
| 4 | Favorites and cart | Close and reopen the app: both are still there |
| 5 | Checkout, orders, profile | Order appears in Firestore and in history; cart is emptied |
| 6 | Security rules | Customer cannot read another user's data or become admin |
| 7 | Story, donation, thank-you card, cities, passport, admin (reviews last) | Admin changes a status; customer sees it live |
| 8 | Polish, full test, APK, demo practice | Release APK works on a real phone |

Phases 1-6 cover every mandatory requirement. Phase 7 is safe to shorten if time runs out.
During phases 1-5 the database allows only signed-in users; phase 6 adds the full rules.

## 7. Demo script
1. Register a new user and show them in the Firebase console.
2. Search, filter, open a product and read its story.
3. Add to favorites and cart, close the app, reopen it: still there.
4. Check out; show the thank-you card, the order in Firestore and the new passport stamp.
5. Log in as admin, mark the order shipped, and show the customer's status change.

## 8. Who explains what (5 people)
Everyone should understand the main flow; each person is the expert on one part.

1. Login, register, validation, Firebase Auth
2. Home, categories, search, filter, product details
3. Favorites, cart, total price
4. Firestore structure, security rules, admin, Contact us messages
5. Checkout, orders, profile, impact counter

## 9. Not building
Real payments, delivery tracking, chat, notifications, Arabic interface, iOS, coupons, stock control.

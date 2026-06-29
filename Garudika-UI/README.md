# 🦅 GARUDIKA — Wear Your Imagination

Custom fashion app — Flutter (iOS + Android)

---

## ▶️ App Kaise Run Karein

### Step 1 — Flutter Install Karo
```
https://docs.flutter.dev/get-started/install
```
Flutter SDK install karo aur PATH mein add karo.

### Step 2 — Dependencies Install Karo
```bash
cd garudika
flutter pub get
```

### Step 3 — Run Karo

**Android emulator ya device pe:**
```bash
flutter run
```

**iOS simulator pe (Mac only):**
```bash
flutter run -d ios
```

**Web browser mein (test ke liye):**
```bash
flutter run -d chrome
```

---

## 📁 Project Structure

```
garudika/
├── lib/
│   ├── main.dart               ← Entry point + routing + bottom nav
│   ├── theme/
│   │   └── app_theme.dart      ← Colors, fonts, theme
│   ├── models/
│   │   └── dress_item.dart     ← DressItem model + sample data
│   ├── screens/
│   │   ├── splash_screen.dart  ← Garudika logo animation
│   │   ├── home_screen.dart    ← Main home (banner, order options, catalog)
│   │   ├── catalog_screen.dart ← Browse designs with filter
│   │   ├── upload_design_screen.dart  ← Reference image upload (5-step)
│   │   ├── describe_design_screen.dart ← AI stylist describe flow
│   │   ├── orders_screen.dart  ← Order tracking with progress
│   │   ├── wishlist_screen.dart
│   │   └── profile_screen.dart
│   └── widgets/
│       ├── garudika_logo.dart  ← Reusable logo widget
│       ├── occasion_chip.dart  ← Occasion filter chips
│       └── design_card.dart    ← Product card with wishlist
├── android/                    ← Android config
├── ios/                        ← iOS config
└── pubspec.yaml                ← Dependencies
```

---

## 🎨 Design System

| Token | Value |
|-------|-------|
| Primary | `#2D4A2D` Dark Forest Green |
| Secondary | `#B8972E` Gold |
| Accent | `#7A8C6E` Sage Green |
| Background | `#F5EFE6` Cream |
| Blush | `#E8A598` |
| Heading Font | Playfair Display |
| Body Font | Poppins |

---

## ✅ Phase 1 — Done (Customer App UI)

- [x] Splash screen — logo animation
- [x] Home screen — banner, 3 order options, occasion filter, catalog grid
- [x] Catalog screen — browse + filter chips
- [x] Upload Design — 5-step flow (Upload → Fabric → Details → Measure → Review)
- [x] Describe & Design — AI stylist UI with mood tags
- [x] Orders screen — tracking with progress steps
- [x] Wishlist screen
- [x] Profile screen
- [x] Bottom navigation

---

## 🔜 Phase 2 — Next

- [ ] Product detail screen
- [ ] Measurement guide screen
- [ ] Checkout + address flow
- [ ] Login/OTP screen

## 🔜 Phase 3 — Admin Panel

- [ ] Order dashboard
- [ ] Design approval
- [ ] Tailor assignment
- [ ] Inventory tracker

## 🔜 Phase 4 — Backend

- [ ] .NET Core 8 Web API
- [ ] MS SQL Server 2021
- [ ] Razorpay payment integration
- [ ] Firebase push notifications

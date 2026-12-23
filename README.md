# MealMint

**Personalized Meal Discovery and Food Delivery Application** built with Flutter and Dart for the Mobile Application Development (MAD) Laboratory.

## Repository Structure

```text
MealMint/
├── lib/
│   ├── main.dart                  # MealMint app (Login, Sign Up, Forgot Password, Landing Page)
│   └── layout_event_demo.dart     # Layout widgets & event listeners demo (Experiment 2)
├── Coding/
│   ├── Experiment 1/
│   │   ├── MAD_Experiment_1.pdf   # Practical record PDF
│   │   ├── Output_Images/         # Captured screenshots
│   │   └── Program/               # Experiment 1 source files
│   └── Experiment 2/
│       ├── MAD_Experiment_2.pdf   # Practical record PDF
│       ├── Output_Images/         # Captured screenshots
│       └── Program/               # Experiment 2 source files
├── android/                       # Android platform configuration
├── ios/                           # iOS platform configuration
├── web/                           # Web platform configuration
├── linux/                         # Linux platform configuration
├── macos/                         # macOS platform configuration
├── windows/                       # Windows platform configuration
├── test/                          # Widget tests
├── analysis_options.yaml          # Dart analyzer & lint rules
├── pubspec.yaml                   # Dependencies & project metadata
└── pubspec.lock                   # Locked dependency versions
```

## Experiments Covered

1. **Experiment 1** – *Implement an Application with Basic Login and Landing Page Creation*
   - Login, Sign Up, and Forgot Password screens with validation and navigation to the MealMint Landing Page.
   - Documentation: `Coding/Experiment 1/MAD_Experiment_1.pdf`

2. **Experiment 2** – *Develop an Application That Uses Layout Managers and Event Listeners*
   - Demonstrates `Scaffold`, `AppBar`, `Column`, `Row`, `GridView.builder`, `Card`, `Expanded`, `Padding`, `TextField`, `InkWell`, `ElevatedButton`, `onChanged`, `onTap`, `onPressed`, and `setState()`.
   - Documentation: `Coding/Experiment 2/MAD_Experiment_2.pdf`

## Environment

- **Flutter SDK:** 3.50.2 (stable)
- **Dart SDK:** 3.14.2
- **Google Chrome:** Web execution & verification

## Getting Started

```bash
flutter pub get
flutter run -d chrome
```

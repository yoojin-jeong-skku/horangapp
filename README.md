# Horang App starter

This folder contains a lightweight SwiftUI starter you can drop into an Xcode project. It keeps the app layer small and showcases a simple MVVM-ish structure, mock services, and starter resources.

## Structure
```
horang app/
├── HorangApp/
│   ├── App/              # Entry point + shared app state
│   ├── Models/           # Data models
│   ├── ViewModels/       # Presentation logic
│   ├── Views/            # SwiftUI screens and components
│   ├── Services/         # API or data providers
│   └── Utils/            # Reusable helpers such as themes
├── Resources/            # Placeholder asset catalogs and preview data
├── Tests/                # Example XCTest target
└── Config/               # Spot for environment files or plist configs
```

## Using the starter
1. Open Xcode and create a new "App" project named `HorangApp`.
2. Replace the generated files with the contents in `horang app/HorangApp` and add the `Resources` folder to the target.
3. Add `Tests/HorangAppTests.swift` to a test target to validate your seed data/services.
4. Drop your welcome image (e.g. `horang-cat.jpg`) into `Resources/Assets.xcassets/HorangCat.imageset/` so the splash card can render the cat photo shown when the app launches.
5. Run on the iOS simulator (iOS 16+) to see the sample UI populate with mock data.

Feel free to expand the structure with networking, persistence, or modules as your project grows.

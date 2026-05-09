# DigitalTrustTask

A brief description of what the project does and its purpose.

---

## 📂 Architecture Overview

The project follows a modular, clean, and scalable architecture to ensure maintainability and testability.

### **1. Layered Architecture**
- **Presentation Layer**
  - Built using SwiftUI / UIKit (update as needed)
  - Responsible for UI rendering and user interactions
  - Uses ViewModels to receive processed data

- **Domain Layer**
  - Contains core business logic
  - Includes UseCases / Interactors
  - Independent of platform frameworks

- **Data Layer**
  - Repositories for fetching/storing data
  - Network services, API clients, persistence storage (CoreData/Realm/UserDefaults)
  - Converts raw data to domain models

### **2. MVVM (Model–View–ViewModel) Pattern**
- **Model**
  - Data structures, API models, domain models
- **View**
  - SwiftUI or UIKit screens
- **ViewModel**
  - Handles business logic for each screen
  - Binds data to the UI using `@Published` properties

### **3. Dependency Injection**
- Loose coupling using initializer injection or DI container
- Helps in unit testing by mocking dependencies

### **4. Networking Layer**
- Uses URLSession / Alamofire (update if needed)
- Structured into:
  - API Router
  - Network Manager
  - Response Handlers
  - Error Handling

### **5. Utilities**
- Extensions
- Helpers
- Constants
- Shared components

---

## 🛠 **Project Requirements**
- **Xcode:** 15+
- **iOS Target:** 15+
- **Swift:** 5.9+
- External dependencies (if any):
  - List frameworks (e.g., SwiftLint, Alamofire, Kingfisher)

Dashboard/
├── Models/
│   └── DashboardModels.swift       — UserProfile, QuickAction, QRCard, PersonalInfoItem, ViewState
├── ViewModels/
│   └── DashboardViewModel.swift    — Protocol + implementation, data binding via closures
├── Views/
│   ├── QuickActionCell.swift       — UICollectionViewCell with press animation
│   ├── QRCardView.swift            — Passport-style gradient card with live QR generation
│   └── PersonalInfoTVCell.swift  & PersonalInfoTVCell.xib   — UITableViewCell with dynamic status badge colors
├── Mock/
│   └── MockDashboardService.swift  — Protocol-based mock with 1.2s simulated delay
├── Controllers/
│   └── DashboardViewController.swift — Coordinator of all views, binds ViewModel
└── Resources/
    └── GradientView.swift & UIColor+Hex.swift           — Hex color extension

---

## ▶️ **Steps to Run the Project**

### **1. Clone the Repository**
```bash
https://github.com/parigelamadhubabu/DigitalTrustTask.git

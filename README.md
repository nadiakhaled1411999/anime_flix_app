
 
🎬 Anime Flix App

A demo Flutter application for browsing and viewing anime details.
The app is built using Clean Architecture to ensure scalability, testability, and maintainability.
It includes a Home screen, a Details screen, and an Upgrade Plan module for future extensions.

---

🛠️ Features

🏠 Home Screen: Displays the main list of anime.

📄 Details Screen: Shows detailed information about a selected anime (description, info, images).

🚀 Upgrade Plan: Placeholder for future features.

🛡️ Error Handling: Centralized error management under core/error.

🌐 Networking: API and HTTP client setup for data fetching.

⚙️ Dependency Injection (DI): Implemented with GetIt for better modularity and reusability.

☀️ Light Theme Only: The app currently supports only Light Theme.

---


📂 Project Structure

lib/
│── core/
│   ├── constants/        → App constants (Strings, Numbers, etc.)
│   ├── DI/               → Dependency Injection setup
│   ├── error/            → Error handling
│   ├── helpers/          → General helper functions
│   ├── networking/       → API & HTTP client
│   ├── routing/          → Navigation and routing management
│   └── widgets/          → Reusable shared widgets
│
│── features/
│   ├── details/          
│   │   ├── data/         → Data sources & Repositories
│   │   ├── logic/        → Cubit / Bloc for state management
│   │   ├── presentation/ → UI layer
│   │   │   ├── screens/  → Details screen (details_screen.dart)
│   │   │   └── widgets/  → Feature-specific widgets
│   │
│   ├── home/             
│   │   ├── data/
│   │   ├── logic/
│   │   └── presentation/
│   │
│   └── upgrade_plan/     → Future upgrade plan module
│
└── main.dart             → App entry point

---

OOP & SOLID Principles Applied

Encapsulation: Each feature has its own data, logic, and presentation layers.

Abstraction: Business logic is separated from UI components.

SRP (Single Responsibility Principle): Every class has a single clear responsibility (Repository, Cubit, Screen, etc.).

OCP (Open/Closed Principle): Code is open for extension (adding new features) but closed for modification.

Dependency Injection: GetIt is used for managing dependencies.

---

📸 Demo Video

https://github.com/user-attachments/assets/7f467494-6507-4471-91e3-62b6d6f50427





<div align="center">

# 📚 Bookly

A Flutter book discovery app with a clean dark UI, featured books, newest books, search, detailed book pages, and loading states.

<img alt="Flutter" src="https://img.shields.io/badge/Flutter-App-02569B?logo=flutter&logoColor=white">
<img alt="Dart" src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white">
<img alt="State Management" src="https://img.shields.io/badge/State%20Management-Bloc%2FCubit-blueviolet">
<img alt="Routing" src="https://img.shields.io/badge/Routing-go__router-orange">
<img alt="Dependency Injection" src="https://img.shields.io/badge/DI-get__it-success">

</div>

---

## ✨ Overview

**Bookly** is a Flutter application for browsing and discovering books through a smooth and simple user experience.  
The app includes a splash screen, home screen sections, search, book details, and polished loading states.

It is organized with a feature-based structure and uses modern Flutter tools such as **Bloc/Cubit**, **Dio**, **go_router**, and **get_it**.

---

## 🚀 Features

- Browse featured books
- Browse newest books
- Search for books
- View detailed information for each book
- Open book preview links
- Skeleton and shimmer loading states
- Clean dark theme
- Responsive Flutter UI
- Organized feature-based project structure

---

## 📸 Screenshots

<div align="center">

| Splash | Home |
|---|---|
| <img src="screenShots/splash.png" width="250" alt="Splash Screen"> | <img src="screenShots/home.png" width="250" alt="Home Screen"> |

| Book Details | Search |
|---|---|
| <img src="screenShots/book_details.png" width="250" alt="Book Details Screen"> | <img src="screenShots/search.png" width="250" alt="Search Screen"> |

| Skeleton Loading |
|---|
| <img src="screenShots/skelton_loading.png" width="250" alt="Skeleton Loading Screen"> |

</div>

---

## 🛠 Tech Stack

- **Flutter**
- **Dart**
- **flutter_bloc / bloc**
- **Dio**
- **go_router**
- **get_it**
- **cached_network_image**
- **url_launcher**
- **google_fonts**
- **equatable**
- **dartz**
- **skeletonizer**
- **shimmer**
- **font_awesome_flutter**

---

## 🧱 Project Structure

```text
lib/
├── core/
├── features/
│   ├── home/
│   │   ├── data/
│   │   └── presentation/
│   ├── search/
│   └── splash/
├── shared/
└── main.dart
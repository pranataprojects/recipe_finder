# 🍳 Recipe Finder (Flutter)

A beautiful Flutter application to search and explore recipes using the [Spoonacular API](https://spoonacular.com/food-api).  
Built to demonstrate **clean UI, state management, API integration, and theming** in Flutter.

---

## ✨ Features
- 🔍 **Search-as-you-type** with debounce  
- 🍽️ Filter by categories: *Breakfast, Lunch, Dinner, Dessert, Vegan, Vegetarian, Gluten Free*  
- 💖 Save **Favorites** locally with `shared_preferences`  
- ⚡ **Cached images** for fast loading  
- 🌙 **Dark/Light theme** support  
- 🖼️ Smooth **Hero animations** between recipe list and detail page  

---

## 🚀 Quick Start

1. **Clone the repo**
   ```bash
   git clone https://github.com/yourusername/recipe_finder.git
   cd recipe_finder
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up environment variables**  
   Copy the example file and put your [Spoonacular API key](https://spoonacular.com/food-api):
   ```bash
   cp assets/.env.example assets/.env
   ```

   Edit `assets/.env`:
   ```env
   SPOONACULAR_API_KEY=YOUR_KEY_HERE
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

---

## 📂 Folder Structure
```
lib/
 ├── models/         # Data models
 ├── services/       # API clients
 ├── providers/      # State management
 ├── screens/        # App pages
 ├── widgets/        # Reusable UI
 └── main.dart       # Entry point
```

---

## 🛠️ Tech Stack
- **Flutter** (Dart)  
- **Provider** (state management)  
- **shared_preferences** (local storage)  
- **http** (API requests)  

---

## 📸 Screenshots
| Home | Detail |
|------|--------|
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) |

---

## 📝 License
This project is open source under the [MIT License](LICENSE).

---

✨ If you like this project, **give it a ⭐ on GitHub** and feel free to fork & contribute!

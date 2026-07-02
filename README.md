# Mindful ToDo List - Daily Ritual 🧘✨

A gorgeous, modern, and fun Flutter ToDo application designed with a warm mindful theme, native high-performance gestures, and a "Daily Dopamine Hit" featuring popular Indian memes.

---

## 🌟 Features

### 🎨 Premium Mindful Aesthetic
- A clean, modern UI styled to match standard warm-palette design tokens:
  - Active tasks are styled as premium white cards with subtle shadow borders.
  - Completed items transition to a soft, semi-transparent light blue-grey style (`#ECF4FF`) with strike-through and a completion timestamp.
  - Interactive custom check-boxes featuring smooth color transitions.

### 📊 Momentum Progress Card
- A dynamic circular progress tracker displaying your completion percentage and active task ratio in real-time.

### 🗑️ Smooth Swipe-to-Delete
- Built using Flutter's native, highly optimized `Dismissible` widget for an ultra-smooth 60/120fps swiping gesture. Swiping a task left automatically deletes it.

### 🎭 Daily Dopamine Hit (Indian Memes)
- Toggling tasks triggers random, classic Indian memes (Vivah, Panchayat, Hera Pheri, Munna Bhai, Gangs of Wasseypur, etc.) at the bottom of the screen.
- All memes are displayed with dialogue text and direct images/gifs (contexts and reference titles are hidden for a cleaner look).
- A smart selection algorithm ensures that you never see the same meme twice in a row.
- Checking off all remaining tasks displays a celebratory dialog overlay (e.g. *Paisa hi paisa hoga!*).

### 🌐 Web-Friendly CORS & Hotlink Bypass
- Image loading is routed through the **`wsrv.nl`** CDN image proxy, allowing all meme assets to load instantly on Flutter Web without getting blocked by browser CORS restrictions or image hotlink policies.

---

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev) (Dart)
- **Local Storage**: [Hive](https://pub.dev/packages/hive) & [hive_flutter](https://pub.dev/packages/hive_flutter) (for persistent, fast local storage)
- **State Management**: Reactive state updates with standard `StatefulWidget` callbacks
- **CDN Proxy**: Cloudflare-backed `wsrv.nl` for hotlink protection bypass

---

## 🚀 Getting Started

### Prerequisites
Make sure you have Flutter installed and configured on your machine. You can check this by running:
```bash
flutter doctor
```

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/mksh2810/ToDo.git
   cd ToDo
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

### Running the Project

#### 📱 Mobile / Desktop
To run the app on an emulator, connected device, or desktop target:
```bash
flutter run
```

#### 🌐 Web
To run on Chrome with the recommended WebGL-free HTML renderer to optimize memory and prevent context loss issues:
```bash
flutter run -d chrome --web-renderer html
```

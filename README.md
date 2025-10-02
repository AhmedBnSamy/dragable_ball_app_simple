# 🎮 Interactive Drag & Drop Demo (Flutter)

A simple **interactive physics widget** built with Flutter.  
Users can drag colored balls 🟢🔵🔴 and drop them into matching colored containers.  
The app demonstrates usage of **Draggable** and **DragTarget** widgets.

---

## 📱 Features
- 🟡 **Draggable colored balls** (at least 3 different colors).
- 🟢 **Matching colored containers** as drop targets.
- 🎨 **Visual feedback** during dragging (hover = border changes).
- ✅ **Success state** when the correct match is made.
- ❌ **Shake animation** for incorrect drops.

---

## 📂 Project Structure

<details>
<summary>Click to expand</summary>
lib/
│
├── main.dart # Entry point, sets up MaterialApp
├── drag_drop_screen.dart # Parent widget managing game state
├── draggable_ball.dart # Draggable ball widget with shake animation
└── drop_target.dart # Drop target container widget
</details>

---

## 🛠️ Code Breakdown

### `main.dart`
- Entry point of the app.
- Runs `MyApp` which loads the `DragDropScreen`.

### `draggable_ball.dart`
- **StatefulWidget** because it handles **shake animation** if dropped incorrectly.
- Uses `Draggable<Color>` to pass ball color data.
- Provides feedback (`opacity`, `childWhenDragging`).
- Shake effect via `AnimationController`.

### `drop_target.dart`
- **StatelessWidget** (state handled by parent).
- Uses `DragTarget<Color>`.
- Gives border feedback (green/red).
- Shows ✅ when drop is correct.
- Calls callback `onDrop` when accepted.

### `drag_drop_screen.dart` (parent logic)
- Manages which targets have been matched.
- Passes `isDropped` state to `DropTarget`.
- Provides list of `DraggableBall`s and `DropTarget`s.

---

## 🚀 How to Run
```bash
flutter pub get
flutter run

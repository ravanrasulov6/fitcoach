# 3D Mobile Animations System

> **Philosophy:** Animations should feel physical, spatial, and extremely reactive.
> **Core Rule:** Use depth (Z-axis), perspective, and physics to create a 3D feel in a 2D interface.

This skill is designed for injecting premium **3D and spatial animations** into Flutter apps using Matrix4, Parallax effects, and the `flutter_animate` package.

---

## 1. The 3 Pillars of 3D Mobile Animation

### 1. Depth (Z-Axis) & Perspective
- **Core Concept:** UI elements aren't just flat; they exist in space.
- **Implementation:** Use `Matrix4.identity()..setEntry(3, 2, 0.001)` to create perspective, followed by `.rotateX()`, `.rotateY()`.
- **flutter_animate usage:** `.flip()` or custom `.transform()` to tilt cards dynamically as they enter or when touched.

### 2. Parallax (Motion Synchronization)
- **Core Concept:** Backgrounds move slower than foregrounds.
- **Implementation:** In PageViews or ScrollViews, translate the background image/video by a fraction of the scroll offset.

### 3. Glass & Shadows (Lighting)
- **Core Concept:** 3D objects cast shadows and refract light.
- **Implementation:** Heavy use of `BackdropFilter` (glassmorphism) layered over moving objects, combined with dynamic `BoxShadow` that changes on tap.

---

## 2. Standard 3D Use Cases

### A. 3D Card Flip on Entry
Every premium card (like Login or Onboarding content) should flip into view:
```dart
CardWidget().animate()
  .fade(duration: 800.ms)
  .flip(
    duration: 800.ms, 
    curve: Curves.easeOutBack, 
    begin: -0.5, // 90 degree flip
    end: 0,
    perspective: 0.002, // 3D depth
    direction: Axis.horizontal
  )
  .scaleXY(begin: 0.8, end: 1.0);
```

### B. Micro-Interactions (Tap & Hold 3D Tilt)
Buttons should depress spatially:
```dart
GestureDetector(
  onTapDown: (_) => setState(() => isPressed = true),
  onTapUp: (_) => setState(() => isPressed = false),
  child: AnimatedScale(
    scale: isPressed ? 0.95 : 1.0,
    duration: 150.ms,
    child: AnimatedContainer(
      duration: 150.ms,
      transform: isPressed 
        ? (Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(0.1)) 
        : Matrix4.identity(),
      child: child,
    ),
  ),
)
```

### C. Parallax Backgrounds
For `PageView`:
```dart
// inside PageView.builder
final offset = position - index;
Transform.translate(
  offset: Offset(offset * 150, 0), // move 150px opposite to scroll
  child: Image/Video(),
)
```

---

## 3. Mandatory Implementation Guidelines

1. **Avoid Jank:** Use `AnimatedBuilder`, `Transform`, and `flutter_animate`. Do NOT animate heavy layout constraints (like `width`/`height`). Animate `scale`, `opacity`, and `transform`.
2. **Curve Selection:** Use bouncy/spring physics (`Curves.easeOutBack`, `Curves.easeOutElastic`) for 3D elements snapping into place.
3. **Hardware Acceleration:** Ensure 3D layers have low complexity. Stack videos *behind* the 3D transforms.

## When to Use
Use this skill when explicitly requested to add "3D animations", "parallax", "premium flips", or cutting-edge spatial motion to an interface.

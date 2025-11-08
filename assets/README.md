# Assets Directory

This directory contains app assets:

## Structure

```
assets/
├── images/        # Images and illustrations
├── icons/         # Custom icons
└── sounds/        # Notification sounds
```

## Adding Assets

1. Add files to the appropriate directory
2. Update `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - assets/images/
       - assets/icons/
       - assets/sounds/
   ```

3. Use in code:
   ```dart
   Image.asset('assets/images/water_drop.png')
   ```

## Recommended Assets

### Images
- App logo
- Onboarding illustrations
- Achievement badges
- Empty state illustrations

### Icons
- Custom drink type icons
- Achievement icons
- Tab bar icons

### Sounds
- Notification sounds
- Success sounds
- Achievement unlock sounds

---

**Note**: Asset files are not included in the repository. Add your own assets as needed.

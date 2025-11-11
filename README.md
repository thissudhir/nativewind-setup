# NativeWind + Tailwind Setup Script for React Native / Expo

This script automatically sets up **Tailwind CSS** and **NativeWind** for your Expo or React Native project — no manual steps needed.

---

## Quick Start

### Save the setup script

Create a new file named **`setup-nativewind.sh`** in the root of your project and paste the script inside it (where **`package.json`** is present).

### Make it executable

```bash
chmod +x setup-nativewind.sh
```

### Run the script

```bash
./setup-nativewind.sh
```

It will:

* Install all required dependencies
* Generate **tailwind.config.js**, **global.css**, **babel.config.js**, **metro.config.js**, and **nativewind-env.d.ts**
* Set up NativeWind + Tailwind automatically

---

## After Setup

### Restart Expo

```bash
npx expo start -c
```

### Use Tailwind classes in your components

```jsx
    <View className="flex-1 items-center justify-center bg-blue-200">
```

---

## Notes

* Tailwind version is **3.4.17** (compatible with NativeWind).
* Script automatically initializes `package.json` if it doesn’t exist.
* For Reanimated, use the specified versions to avoid build issues.

---

## Common Commands

| Task                              | Command                   |
| --------------------------------- | ------------------------- |
| Run script                        | `./setup-nativewind.sh`   |
| Clear Expo cache                  | `npx expo start -c`       |
| Recreate Tailwind config manually | `npx tailwindcss init -p` |

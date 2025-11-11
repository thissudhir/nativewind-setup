#!/usr/bin/env bash
set -euo pipefail

echo "NativeWind + Tailwind setup for React Native / Expo"

# Ensure we are in a Node project
if [ ! -f package.json ]; then
  echo "package.json not found — initializing npm project..."
  npm init -y >/dev/null
fi

echo "1) Installing libraries and dependencies..."
npm install nativewind react-native-reanimated@~3.17.4 react-native-safe-area-context@5.4.0
npm install --dev tailwindcss@^3.4.17 prettier-plugin-tailwindcss@^0.5.11

echo "2) Creating Tailwind config..."
# Create a default file (in case tools/scripts rely on it existing)
npx tailwindcss init -p >/dev/null || npx tailwindcss init >/dev/null

# Overwrite with the required config (corrected braces)
cat > tailwind.config.js <<'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  // NOTE: Update this to include the paths to all files that contain Nativewind classes.
  content: ["./app/**/*.{js,jsx,ts,tsx}", "./components/**/*.{js,jsx,ts,tsx}"],
  presets: [require("nativewind/preset")],
  theme: {
    extend: {},
  },
  plugins: [],
}
EOF

echo "3) Creating global.css with Tailwind directives..."
cat > global.css <<'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;
EOF

echo "4) Adding Babel preset..."
cat > babel.config.js <<'EOF'
module.exports = function (api) {
  api.cache(true);
  return {
    presets: [
      ["babel-preset-expo", { jsxImportSource: "nativewind" }],
      "nativewind/babel",
    ],
  };
};
EOF

echo "5) Creating metro.config.js..."
cat > metro.config.js <<'EOF'
const { getDefaultConfig } = require("expo/metro-config");
const { withNativeWind } = require('nativewind/metro');

const config = getDefaultConfig(__dirname);

module.exports = withNativeWind(config, { input: './global.css' });
EOF

echo "6) Creating TypeScript env file for NativeWind..."
cat > nativewind-env.d.ts <<'EOF'
/// <reference types="nativewind/types" />
EOF

echo "✅ All set!"
echo "• Packages installed"
echo "• tailwind.config.js created"
echo "• global.css created"
echo "• babel.config.js created"
echo "• metro.config.js created"
echo "• nativewind-env.d.ts created"

echo ""
echo "Next steps (typical):"
echo "  - Restart your dev server so Metro picks up the config."
echo "  - Use className on RN/Expo components: <View className=\"p-4\">..."

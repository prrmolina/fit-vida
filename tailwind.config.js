/** @type {import('tailwindcss').Config} */
export default {
  content: [
    './index.html',
    './src/**/*.{js,jsx}',
  ],
  theme: {
    extend: {
      colors: {
        'primary': '#4CAF50',
        'primary-light': '#A5D6A7',
        'primary-dark': '#388E3C',
        'bg-app': '#F5F5F5',
        'card': '#FFFFFF',
        'text-primary': '#1B1B1B',
        'text-secondary': '#6B7280',
      },
      borderRadius: {
        'xl': '16px',
        '2xl': '24px',
      },
      maxWidth: {
        'app': '420px',
      },
    },
  },
  plugins: [],
}

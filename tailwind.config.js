/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: '#0B3D91',
          50: '#E6EDF7',
          100: '#CCDAEF',
          200: '#99B5DF',
          300: '#6690CF',
          400: '#336BBF',
          500: '#0B3D91',
          600: '#093174',
          700: '#072557',
          800: '#04193A',
          900: '#020C1D',
        },
        safety: {
          DEFAULT: '#F5A623',
          50: '#FEF6E7',
          100: '#FDEDCF',
          200: '#FBDB9F',
          300: '#F9C96F',
          400: '#F7B73F',
          500: '#F5A623',
          600: '#E08A0D',
          700: '#AB690A',
          800: '#764907',
          900: '#412804',
        },
      },
      fontFamily: {
        sans: ['Inter', 'Arial', 'sans-serif'],
      },
    },
  },
  plugins: [],
}

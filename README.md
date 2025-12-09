# React Translator & Random String Generator App

A modern React application featuring a text translator and random string generator with client-side routing.

## Features

- 🌐 **Text Translator**: Translate English text to multiple languages using RapidAPI's Google Translate API
- 🎲 **Random String Generator**: Generate random strings with customizable options using React hooks (useState, useCallback, useEffect)
- 🧭 **Client-Side Routing**: Navigate between pages using React Router DOM
- 💅 **Modern UI**: Beautiful, responsive design built with Tailwind CSS

## Setup Instructions

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Set up RapidAPI Key (for Translator)**
   - Get a free API key from [RapidAPI Google Translate](https://rapidapi.com/googlecloud/api/google-translate1)
   - Create a `.env` file in the root directory
   - Add your API key:
     ```
     VITE_RAPIDAPI_KEY=your_api_key_here
     ```

3. **Run the Development Server**
   ```bash
   npm run dev
   ```

4. **Build for Production**
   ```bash
   npm run build
   ```

## Project Structure

```
src/
├── components/
│   ├── Layout.jsx          # Main layout with navigation
│   ├── Translator.jsx      # Text translator component
│   └── RandomStringGenerator.jsx  # Random string generator component
├── App.jsx                 # Main app component with routing
├── main.jsx               # Entry point
└── index.css              # Tailwind CSS imports
```

## Technologies Used

- React 18
- React Router DOM 6
- Tailwind CSS 3
- Vite
- RapidAPI (Google Translate)

## Components

### Translator
- Input English text
- Select target language from 11 supported languages
- Real-time translation using RapidAPI
- Error handling and loading states

### Random String Generator
- Configurable string length (1-100 characters)
- Options to include letters, numbers, and special characters
- Generation history (last 10 strings)
- Copy to clipboard functionality
- Uses useState, useCallback, and useEffect hooks as required

## Routing

- `/` or `/translator` - Text Translator page
- `/random-string` - Random String Generator page


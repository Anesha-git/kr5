import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// Для GitHub Pages укажите base: '/имя-репозитория/'
export default defineConfig({
  plugins: [react()],
  base: '/',
  server: { open: true } // сам открывает браузер при запуске
});

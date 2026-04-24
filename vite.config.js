import { defineConfig } from 'vite';
import elm from 'vite-plugin-elm';

export default defineConfig({
  plugins: [elm()],
  root: '.',
  build: {
    outDir: 'dist',
    emptyOutDir: true,
  },
});

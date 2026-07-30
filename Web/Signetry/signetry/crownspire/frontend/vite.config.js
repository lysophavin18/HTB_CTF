import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  build: { outDir: 'dist', emptyOutDir: true },
  server: {
    proxy: Object.fromEntries(
      ['/stage', '/seal', '/withdraw', '/finalize', '/files', '/api'].map((p) => [
        p,
        { target: 'http://localhost:4000', changeOrigin: true },
      ])
    ),
  },
})

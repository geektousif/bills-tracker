import { defineConfig } from 'vite'
import RubyPlugin from 'vite-plugin-ruby'
import * as path from "node:path";
import { fileURLToPath } from 'node:url';


export default defineConfig({
  plugins: [
    RubyPlugin(),
  ],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'frontend'),
      "lucide": fileURLToPath(new URL("./node_modules/lucide/dist/esm/lucide/src/lucide.js", import.meta.url)),
    }
  },
  build: { sourcemap: false },
  
})

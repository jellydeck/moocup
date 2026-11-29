import { svelteDevtools } from '@sveltejs/vite-devtools-svelte';
import adapter from '@sveltejs/adapter-static';
import tailwindcss from '@tailwindcss/vite';
import { sveltekit } from '@sveltejs/kit/vite';
import { defineConfig } from 'vite';

export default defineConfig({
	plugins: [svelteDevtools(), tailwindcss(), sveltekit({ adapter: adapter() })],
	devtools: { apply: 'serve', clientAuth: true }
});

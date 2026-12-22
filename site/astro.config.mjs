import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

const site = 'https://arithmandar.github.io';
const base = '/Atlas';

export default defineConfig({
	site,
	base,
	integrations: [
		starlight({
			title: { en: 'Atlas', 'zh-TW': 'Atlas 地圖集' },
			description: 'Dungeon and raid maps for World of Warcraft, inside the game.',
			favicon: '/favicon.png',
			defaultLocale: 'root',
			locales: {
				root: { label: 'English', lang: 'en' },
				'zh-tw': { label: '繁體中文', lang: 'zh-TW' },
			},
			social: [{ icon: 'github', label: 'GitHub', href: 'https://github.com/arithmandar/Atlas' }],
			editLink: { baseUrl: 'https://github.com/arithmandar/Atlas/edit/main/site/' },
			head: [
				{ tag: 'meta', attrs: { property: 'og:image', content: `${site}${base}/og.jpg` } },
			],
			sidebar: ['getting-started', 'map-packs', 'using-atlas', 'troubleshooting', 'support', 'about'],
			customCss: [
				'@fontsource/alegreya/700.css',
				'@fontsource/alegreya-sans/400.css',
				'@fontsource/alegreya-sans/700.css',
				'./src/styles/theme.css',
			],
			components: {
				Hero: './src/components/Hero.astro',
				Footer: './src/components/Footer.astro',
			},
		}),
	],
});

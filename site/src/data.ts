/** Homepage data. Marker positions are pixels on the 512 x 512 map image. */

export const CF = 'https://www.curseforge.com/wow/addons/';

export type Lang = 'en' | 'zh';

export const legend = [
	{ id: 'A', x: 428, y: 377, en: 'Entrance (Front)', zh: '入口（前方）', exit: true },
	{ id: 'B', x: 131, y: 364, en: 'Entrance (Back)', zh: '入口（後方）', exit: true },
	{ id: '1', x: 360, y: 471, en: 'Baelog', zh: '巴爾洛戈' },
	{ id: '2', x: 311, y: 327, en: 'Remains of a Paladin', zh: '聖騎士的遺體' },
	{ id: '3', x: 314, y: 376, en: 'Revelosh', zh: '魯維羅什' },
	{ id: '4', x: 183, y: 382, en: 'Ironaya', zh: '艾隆納亞' },
	{ id: '5', x: 116, y: 318, en: 'Obsidian Sentinel', zh: '黑曜石哨兵' },
	{ id: '6', x: 273, y: 314, en: 'Annora', zh: '安諾拉' },
	{ id: '7', x: 268, y: 222, en: 'Ancient Stone Keeper', zh: '古代的石頭看守者' },
	{ id: '8', x: 97, y: 163, en: 'Galgann Firehammer', zh: '加加恩·火錘' },
	{ id: '9', x: 71, y: 99, en: 'Grimlok', zh: '格瑞姆洛克' },
	{ id: '10', x: 220, y: 72, en: 'Archaedas', zh: '阿札達斯' },
	{ id: '11', x: 200, y: 30, en: 'The Discs of Norgannon', zh: '諾甘農圓盤' },
];

export const modules = [
	{ slug: 'atlas-classicwow', en: 'Kalimdor & Eastern Kingdoms', zh: '卡林多與東部王國' },
	{ slug: 'atlas-burningcrusade', en: 'Burning Crusade', zh: '燃燒的遠征' },
	{ slug: 'atlas-wrathofthelichking', en: 'Wrath of the Lich King', zh: '巫妖王之怒' },
	{ slug: 'atlas-cataclysm', en: 'Cataclysm', zh: '浩劫與重生' },
	{ slug: 'atlas-mistsofpandaria', en: 'Mists of Pandaria', zh: '潘達利亞之謎' },
	{ slug: 'atlas-worldofdraenor', en: 'Warlords of Draenor', zh: '德拉諾之霸' },
	{ slug: 'atlas-legion', en: 'Legion', zh: '軍臨天下' },
	{ slug: 'atlas-battle-for-azeroth', en: 'Battle for Azeroth', zh: '決戰艾澤拉斯' },
	{ slug: 'atlas-shadowlands', en: 'Shadowlands', zh: '暗影之境' },
	{ slug: 'atlas-dragonflight', en: 'Dragonflight', zh: '巨龍崛起' },
	{ slug: 'atlas-the-war-within', en: 'The War Within', zh: '地心之戰' },
	{ slug: 'atlas-midnight', en: 'Midnight', zh: '至暗之夜' },
];

export const plugins = [
	{ slug: 'atlas-classorderhalls', en: 'Class Order Halls', zh: '職業大廳' },
	{ slug: 'atlas-battlegrounds', en: 'Battlegrounds', zh: '戰場' },
	{ slug: 'atlas-dungeon-locations', en: 'Dungeon Locations', zh: '地城位置' },
	{ slug: 'atlas-outdoor-raids', en: 'Outdoor Raids', zh: '戶外團隊' },
	{ slug: 'atlas-transportation', en: 'Transportation', zh: '交通' },
];

/** In headings, | marks where a Chinese line may break. */
export const ui = {
	en: {
		title: 'Know the dungeon before you pull.',
		lead: 'Atlas puts detailed, numbered maps of World of Warcraft dungeons and raids inside the game. Open it, pick a map, and see where every boss, portal and exit is.',
		get: 'Get Atlas on CurseForge',
		start: 'How to set it up',
		map: 'Uldaman',
		zone: 'Badlands',
		hint: 'Select an entry to find it on the map.',
		alt: 'Atlas map of Uldaman with numbered markers for bosses and letters for entrances',
		twoTitle: 'Atlas needs at least one map pack',
		two: 'Atlas itself is the browser and comes without maps. Install it together with the map packs you want, and update each one on its own.',
		one: 'Install Atlas',
		pick: 'Add your map packs',
		packs: 'Dungeons and raids',
		plugins: 'Other maps',
		versions: 'The same Atlas download covers Retail, WoW Forever, Mists of Pandaria Classic, Burning Crusade Classic and Classic Era. Map packs differ, so check the game version on each download page.',
		which: 'Help me choose',
		gallery: 'Closer to a satellite photo than a sketch',
		galleryText: 'Many Atlas maps are built from the game’s own minimap imagery, so rooms and corridors look the way they do when you walk through them.',
		shots: ['Maraudon', 'Karazhan', 'Icecrown Citadel', 'Northrend flight paths'],
	},
	zh: {
		title: '開打之前，|先看懂副本。',
		lead: 'Atlas 把魔獸世界的地城與團隊副本地圖放進遊戲裡，每張都有詳細編號。打開、選張地圖，首領、傳送門和出口在哪裡一目了然。',
		get: '到 CurseForge 下載 Atlas',
		start: '安裝教學',
		map: '奧達曼',
		zone: '荒蕪之地',
		hint: '點選項目，就會在地圖上標出位置。',
		alt: 'Atlas 的奧達曼地圖，以數字標示首領、以字母標示入口',
		twoTitle: 'Atlas 要搭配|至少一個地圖包',
		two: 'Atlas 本身是地圖瀏覽器，不含地圖。請連同您要的地圖包一起安裝，之後也能各自更新。',
		one: '安裝 Atlas',
		pick: '加上您要的地圖包',
		packs: '地城與團隊副本',
		plugins: '其他地圖',
		versions: '同一個 Atlas 就能用在正式服、WoW Forever、潘達利亞之謎經典版、燃燒的遠征經典版與經典時期。各地圖包支援的版本不同，請在下載頁面確認。',
		which: '不知道選哪個？',
		gallery: '像衛星照片，|不只是示意圖',
		galleryText: '許多 Atlas 地圖取材自遊戲內建的小地圖影像，房間和通道的樣子，就跟您走進去時看到的一樣。',
		shots: ['瑪拉頓', '卡拉贊', '冰冠城塞', '北裂境飛行路線'],
	},
};

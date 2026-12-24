# Broadside Bay

An open-world pirate ship game that runs in the browser. Sail a foggy sea, fight with cannon broadsides, dig up buried treasure, rob merchants, dodge the Crown's navy, and spend your plunder in port on better ships, cannons and upgrades.

To dig, sail beside an island marked with a red X and furl your sails.

- **Base:** gather wood, stone, food and fresh water from resource islands, found a base on an empty island, raise buildings and set up supply camps
- **Raids:** silence the cannon towers of enemy strongholds and land your crew, and defend your own base from raiding parties
- **Crew:** hire sailors whose gunnery, helm, rigging and fighting skills change how the ship handles
- **Main story:** The Drowned Crown, 14 chapters in four acts with talking characters, a choice and an ending. Follow the orange star
- **Levels:** nearly everything earns XP. The captain gains a skill point per level, and every sailor aboard learns too
- **Giant squid:** now and then one seizes your ship in open water. Shoot off its six arms
- **Outfitting:** arrange cannons and stores on a deck grid shaped like your hull, turn guns to face any side (at most 2 guns, or 1 mortar or carronade, over the bow and again over the stern), and bolt armour and a ram to slots around the outside. Every ship has a weight limit, and each point over it costs 1% speed
- **Weapons:** new cannons unlock through quests, and research at your base improves them
- **Quests:** a story chain, side goals and repeatable jobs in port
- **The King's Fury:** a colossal Crown flagship that sails a fixed route and circles each stronghold
- **Fishing:** find circling shadows, cast a line and reel in six kinds of fish
- **Weather:** rain, fog, calms, storms with lightning, and whirlpools

There is nothing to install or build. The whole game is `index.html`.

## Play it

Once GitHub Pages is on: https://99ambler-dev.github.io/broadside-bay/

You can also open `index.html` in any modern browser. To turn on GitHub Pages:

1. Put `index.html` and this file at the top level of your repository.
2. Open **Settings**, then **Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, pick your main branch and the `/ (root)` folder, and save.
4. After a minute or so, the game is live at `https://99ambler-dev.github.io/broadside-bay/`.

A short hands-on tutorial starts on your first voyage. You can replay it from the title screen.

## Controls

| Key | Action |
|---|---|
| A / D or left / right | Steer |
| W / S or up / down | Raise or lower sails |
| Space | Fire the side facing the nearest enemy |
| Q / E | Fire the port or starboard side |
| F | Fire the bow and stern guns |
| Enter | Dock, when inside a harbour ring |
| B | Found a base, build a camp, land the crew, or cast a line |
| Mouse wheel, or + / - | Zoom |
| M | Map |
| J | Quest log |
| N | Music on or off |
| P or Esc | Pause |

Made for desktop browsers with a keyboard.

## Change the game

The numbers are in plain tables near the top of the script in `index.html`:

- `SHIPS`: health, speed, turning, cannon slots and price
- `GUNS`: damage, reload, range and price of each cannon
- `BUILD`, `CAMP`, `YIELD`, `GOODS`: base buildings, camps and goods
- `CREW`, `NEED`, `SKILLS`: berths, minimum crew and sailor skills
- `DEFENDERS`, `GRIT`, `PLUNDER`, `PARTIES`: strongholds and raiding parties
- `QUESTS`, `SKIES`: quests and weather
- `DECKS`, `BEARS`, `STOWED`, `AMMOROOM`, `HOLDROOM`, `BAYS`, `PLATEPRICE`, `RAMPRICE`: deck grids, weight limits, starting stores, what each store carries, below-deck fittings, armour and ram
- `UNLOCK`, `LAB`: which quest unlocks each cannon, and weapon research
- `FISH`, `GROUNDS`: fish and fishing grounds
- `UPS`: upgrades and their first-level prices
- `RELICS`: the special item each port sells
- `FOES`: enemy ships, merchants and bosses, and the gold they drop
- `PORTS`, `LAIRS`, `WATERS`: harbour positions, boss positions, and which enemies sail where
- `VIEW`: how far you can see through the fog
- `SINK`, `WRECK`: how long wrecks float and how much they hurt
- `LOOT`: how long dropped loot floats
- `SHOAL`, `GRIND`: how near land is too near, and how fast it damages ships

Progress is saved in the player's own browser. The sea is drawn with WebGL 2 and falls back to a simpler look where that is unavailable. The fonts load from Google Fonts, and the game falls back to standard fonts when offline.

## Releasing a new version

Run `./release.sh "What changed"`. It stamps the next version number into the game, commits and pushes. The live site also counts the commits on GitHub, so the number on the title screen moves up with every push, even one made on the website.

# Broadside Bay

An open-world pirate ship game that runs in the browser. Sail a foggy sea, fight with cannon broadsides, dig up buried treasure, rob merchants, dodge the Crown's navy, and spend your plunder in port on better ships, cannons and upgrades.

To dig, sail beside an island marked with a red X and furl your sails.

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
| Enter | Dock, when inside a harbour ring |
| M | Map |
| P or Esc | Pause |

Made for desktop browsers with a keyboard.

## Change the game

The numbers are in plain tables near the top of the script in `index.html`:

- `SHIPS`: health, speed, turning, cannon slots and price
- `GUNS`: damage, reload, range and price of each cannon
- `UPS`: upgrades and their first-level prices
- `RELICS`: the special item each port sells
- `FOES`: enemy ships, merchants and bosses, and the gold they drop
- `PORTS`, `LAIRS`, `WATERS`: harbour positions, boss positions, and which enemies sail where
- `VIEW`: how far you can see through the fog
- `SINK`, `WRECK`: how long wrecks float and how much they hurt
- `LOOT`: how long dropped loot floats
- `SHOAL`, `GRIND`: how near land is too near, and how fast it damages ships

Progress is saved in the player's own browser. The sea is drawn with WebGL 2 and falls back to a simpler look where that is unavailable. The fonts load from Google Fonts, and the game falls back to standard fonts when offline.

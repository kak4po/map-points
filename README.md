# Map points

Puts your own places on the map of a VI server, with a GPS route to each one.

It is one of the resources every new VI server starts with. When you click **Create server** in SudoSix, the newest version is downloaded from here.

## What it does

- Adds places to the map for every player
- Shows a place's name in the world when you get close to it
- Sets a GPS route to a place
- Groups places into categories that other resources can show or hide
- Lets other resources add and remove places while the server is running

The map starts empty, so you choose what goes on it.

## Install

New servers made with SudoSix already have it. To add it yourself:

1. Download this repository (**Code > Download ZIP**).
2. Put the files in your server's `resources` folder, in a folder called `map-points`.
3. Add this line to your `server.cfg`:

```
ensure map-points
```

## Settings

Everything is in `config.lua`. Save the file and the map updates while you are playing.

```lua
Config.Points = {
    { id = 'airport', label = 'Vice City Airport', category = 'travel', x = -2181.0, y = -791.0, z = 4.5 },
}

Config.LabelDistance = 40.0
```

| Part of a place | What it is | Needed |
|---|---|---|
| `id` | A short name of its own, used by commands and scripts | Yes |
| `x`, `y`, `z` | Where it is | Yes |
| `label` | The name players see | No, uses the `id` |
| `category` | The group it belongs to | No, uses `other` |
| `sprite` | The icon | No |
| `scale` | How big the icon is | No |

`Config.LabelDistance` is how close you have to be to see a place's name. `0` switches the names off.

**Tip:** type `coords` in the F8 console to see where you are standing.

## Commands

Type these in the F8 console, or in the chat with a `/` in front.

| Command | What it does |
|---|---|
| `points` | Lists the places on the map, in F8 |
| `route <id>` | Sets a GPS route to a place |

## For developers

**From a client script**, for one player:

```lua
exports['map-points']:AddPoint({ id = 'shop', label = 'My shop', category = 'shops', x = 1, y = 2, z = 3 })
exports['map-points']:RemovePoint('shop')
exports['map-points']:SetRoute('shop')
exports['map-points']:SetCategoryVisible('shops', false)
local points = exports['map-points']:GetPoints()
```

**From a server script**, for everyone, including players who join later:

```lua
exports['map-points']:AddPoint({ id = 'event', label = 'Event', category = 'events', x = 1, y = 2, z = 3 })
exports['map-points']:RemovePoint('event')
```

## Known problem

On the big map, GTA 6 can call a place "Objective" instead of using its own name. The name in the world is right.

## Files

| File | What it is |
|---|---|
| `fxmanifest.lua` | Tells the server what to load |
| `config.lua` | Your places |
| `client.lua` | Draws the places for each player |
| `server.lua` | Shares places that server scripts add |

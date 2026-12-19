# Feature ideas

What other Omarchy plugins do for AirPods that this menu doesn't yet. From the 10 results for "airpod" in the [plugin catalog](https://plugins.omarchy.org/?draft=airpod#catalog) on 19 December 2026.

This is based on each plugin's description and docs. None of them were installed or tested, and the effort sizes are rough guesses.

## Missing here

| Feature | Seen in | What it would add | Effort |
|---|---|---|---|
| Sound quality choice | [Bluetooth Headphones](https://github.com/hominluo/omarchy-airpods) | Choose AAC, SBC or SBC-XQ, remembered for each pair | Small |
| Middle-click to connect or disconnect | [Podbay](https://github.com/jvdp11/omarchy-podbay) | A shortcut on the bar icon | Small |
| Call/music mode | Bluetooth Headphones | Shows which app is using the microphone when music sounds muffled, and can lock music quality | Medium |
| Pair new AirPods from the menu | Podbay | No trip to the Bluetooth panel | Medium |
| "Connect?" when the case opens | Podbay | A notification with Connect and Ignore buttons | Medium |
| Preferred pair | Podbay | Rank pairs, or set one to connect only by hand | Medium |
| iPhone and laptop switching | [FleetPods](https://github.com/DanMacDonald/fleetpods) | Pressing play on the laptop moves the AirPods over, without taking them from an iPhone that's playing. Also shows which device has them | Large |
| Blur the screen when you look away | [LookAway](https://github.com/artemisa81/lookaway) | Uses the AirPods' head tracking. Tested by its author on AirPods Pro 2 only | Large |

Podbay also has animated pixel art that moves to the music.

## Where to start

1. **Sound quality choice and middle-click.** Both are small and fit the menu as it is.
2. **iPhone switching** would be the most useful for anyone who swaps often, but it's a project of its own.

Things to know first:

- FleetPods has its own background program, so it can't simply run alongside `pods`.
- LookAway's docs say it conflicts with other AirPods programs, because it needs the same control link to the AirPods.

## Already covered

- **In this menu:** battery levels, listening modes, the Adaptive slider, Conversation Awareness, One-Bud ANC, ear detection, and connecting and disconnecting each pair.
- **By [`pods`](https://github.com/superultrainc/pods) underneath:** low-battery and dropped-connection warnings, reconnecting when a bud goes in, resuming what it paused, and a high-quality microphone that doesn't reduce music quality. Reconnecting needs the `Experimental = true` setting described in the [README](../README.md#good-to-know).
- **Not mentioned in the docs of the other plugins:** choosing what each squeeze does separately for the left and right AirPod.

## Looked at, nothing to add

| Plugin | Why |
|---|---|
| [AirPods In-Ear Guard](https://github.com/artinlenz-labs/omarchy-airpods) | Keeps the AirPods blocked until one is in your ear, which would get in the way of the Connect switch here |
| [AirPods](https://github.com/thisisgm/omarchy-pods) | The earlier version of `pods`, now maintenance-only |
| [Audio + AirPods](https://github.com/supercleanse/omarchy-airpods) | Mostly sets up squeeze controls this menu already has. Its one extra is help recovering a broken pairing |
| [Gadget Batteries](https://github.com/69Harold69/omarchy-gadget-batteries) | Battery levels for many kinds of device |
| [OmaWidgets](https://github.com/fabandrade88/OmaWidgets) | Desktop cards, including an AirPods one that shows the same readings |
| [OnePlus Experience](https://github.com/buildscript-dev/omarchy-oneplus-experience) | For OnePlus earbuds |

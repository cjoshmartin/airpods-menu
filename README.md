# AirPods menu

An AirPods menu for the Omarchy bar. It adds these to the one that comes with the [`pods`](https://github.com/superultrainc/pods) package:

- **Connect and disconnect** each paired set from the menu.
- **Presses:** choose what squeezing once, twice, three times or holding does, separately for the left and right AirPod.
- **Skipping songs** by squeezing twice or three times.
- **Follow the pair you're wearing:** sound and the microphone move to it.

| The menu | Choosing what a squeeze does |
|---|---|
| <img src="screenshots/menu.png" width="380" alt="The AirPods menu, with a connect switch, battery levels, listening modes and the Presses section"> | <img src="screenshots/presses.png" width="380" alt="The Presses section with Left AirPod and Squeeze twice open, listing the actions to choose from, with Volume down chosen"> |

## Install or update

This needs the `pods` package, with its service running:

```bash
omarchy pkg add pods
```

Then:

```bash
./install.sh
```

To see which installed files differ from this folder, without changing anything:

```bash
./install.sh --check
```

Make changes here, then run the installer. It only copies files that changed. If the bar also shows the original AirPods icon (`superwhisper.pods`), remove that one.

## What's in here

| Path | What it is | Installed to |
|---|---|---|
| `plugin/` | The bar menu, based on the one in `pods` 1.0.8 | `~/.config/omarchy/plugins/josh.pods` |
| `bin/airpods-bt` | Lists, connects and disconnects paired AirPods | `~/.local/bin` |
| `bin/airpods-presses` | Carries out the squeezes you've changed | `~/.local/bin` |
| `bin/airpods-follow` | Moves sound and the microphone to the pair being worn | `~/.local/bin` |
| `systemd/` | Keeps the last two running | `~/.config/systemd/user` |
| `wireplumber/` | Lets the AirPods send next and previous | `~/.config/wireplumber/wireplumber.conf.d` |

Your choices for each squeeze are in `~/.config/airpods-presses/settings.json`, which isn't kept here.

## Good to know

- **Keep `mpris-proxy` off.** It conflicts with the setting that makes skipping songs work.
- **Squeezes you haven't changed** are still handled by the AirPods themselves. `airpods-presses` only takes over a squeeze when either side is set to something else.
- **After connecting,** changed squeezes take about 15 seconds to start working.
- **Read highlighted text** is only offered as an action when the separate Speak Selection project is installed.
- **Case battery while the AirPods are away** needs `Experimental = true` under `[General]` in `/etc/bluetooth/main.conf`.
- **AirPods Max** have no stems, so they don't get the Presses section.

To see what the press helper is doing:

```bash
journalctl --user -u airpods-presses -f
```

## Licence

MIT, see [`LICENSE`](LICENSE).

The menu in `plugin/` is based on `pods` by SuperUltra, Inc., under the MIT licence in [`plugin/LICENSE`](plugin/LICENSE).

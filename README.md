# ghostty-live

A colourful, animated setup for [Ghostty](https://ghostty.org): a mascot that moves inside your fastfetch output, a glowing cursor with a rainbow trail, and a neon prompt.

![Demo](docs/demo.gif)

- **Moving mascot**: breathes, blinks, waves, walks and jumps in a 14 second loop. It is ordinary text printed by fastfetch; a shader does the animation.
- **Cursor**: soft glow, and a short rainbow trail when it moves.
- **Live Aurora theme**: bright colours on purple-navy.
- **Neon prompt** for Starship, used only inside Ghostty.
- **Optional**: slow northern lights in the background, off by default.

## Install

Needs Ghostty with cursor shader support (made on 1.4.0) and a Nerd Font. The mascot and prompt also need fastfetch, Starship and zsh.

```sh
git clone https://github.com/mMobiusStrip/ghostty-live
cd ghostty-live
./install.sh
```

The installer copies files into `~/.config/ghostty` and adds one line to your `config`; your other settings stay as they are. Then add this to your `.zshrc`, before `starship init`:

```sh
source ~/.config/ghostty/live/live.zsh
```

Remove it with `./install.sh --remove`, and delete the `source` line.

## Adjust

| What | Where |
|---|---|
| Trail length | `SURE` in `shaders/cursor-trail.glsl` |
| Mascot loop length, glow | `TUR`, `HALE` in `shaders/mascot.glsl` |
| Background aurora | uncomment its line in `live.conf` |
| Mascot shape | `mascot.py`, then run it |

Run `./install.sh` again after a change. The shaders redraw continuously, which uses some GPU; set `custom-shader-animation = false` in `live.conf` to stop that.

## Türkçe

Ghostty için renkli ve hareketli bir görünüm: fastfetch çıktısında hareket eden maskot, parlayan ve iz bırakan imleç, neon prompt. Kurmak için `./install.sh`, kaldırmak için `./install.sh --remove`. Maskot ve prompt için yukarıdaki `source` satırını `.zshrc` dosyanda `starship init` satırından önceye ekle.

## License

MIT for the code. The mascot is a fan-made drawing of Anthropic's Claude mascot; this project is not affiliated with Anthropic.

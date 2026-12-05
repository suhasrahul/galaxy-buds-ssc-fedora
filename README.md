# galaxy-buds-ssc-fedora

One-command installer for the **Samsung Seamless Codec (SSC)** on Fedora, so Galaxy Buds play from a Linux laptop with Samsung's own codec instead of AAC.

It builds and installs the reverse-engineered PipeWire plugin from [lori28167/SamsungScalableCodec-linux](https://github.com/lori28167/SamsungScalableCodec-linux), which contains no Samsung code. This repo is only the installer; all credit for the codec work goes to that project.

## Install

```bash
git clone https://github.com/suhasrahul/galaxy-buds-ssc-fedora.git
cd galaxy-buds-ssc-fedora
bash install.sh
```

The script:

1. installs the build tools (`meson gcc pipewire-devel bluez-libs-devel`; asks for your password),
2. downloads the plugin source to `~/.local/src/SamsungScalableCodec-linux` (override with `SSC_SRC=...`),
3. builds it and runs its tests (nothing is installed if they fail),
4. installs it, restarts WirePlumber and reconnects your Buds,
5. shows the codec in use: **`ssc` means it works**; `aac`/`sbc` means the Buds refused it and audio fell back safely.

## Profiles

| Profile | Quality |
|---|---|
| Samsung Scalable Codec (SSC) | 44.1/48 kHz, up to 229 kbit/s. Default, preferred over AAC |
| Samsung Scalable Codec UHQ (96 kHz) | 96 kHz / 24-bit, up to 584 kbit/s. Experimental: start at low volume |

Pick one in **Settings → Sound → Output** (select the Buds, then the configuration).

## Commands

| Command | Action |
|---|---|
| `bash install.sh` | Build and install (run again after every PipeWire update) |
| `bash install.sh --status` | Show the codec in use |
| `bash install.sh --uninstall` | Remove the plugin, back to AAC |

## Good to know

- **Run it again after every PipeWire update.** The plugin is built against the installed PipeWire version; if the Buds suddenly show AAC, it needs rebuilding.
- If the Buds refuse the codec, PipeWire falls back to AAC/SBC on its own.
- **Tested:** Galaxy Buds3 Pro on Fedora 45 (GNOME 51, PipeWire 1.6.12). The plugin's author tested Buds3 Pro on Fedora 44. Other Buds are untested.
- It is high-resolution, not lossless: SSC is a lossy codec, on Galaxy phones too.
- The plugin installs as PipeWire's `aptx` plugin (Fedora ships none), so a real aptX plugin can't be installed alongside it.

## Disclaimer

Independent interoperability project, not affiliated with or endorsed by Samsung. Samsung, Galaxy Buds and Seamless Codec are trademarks of their owners. Experimental software; use at your own risk.

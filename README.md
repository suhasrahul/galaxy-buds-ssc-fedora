<p align="center">
  <img src="assets/banner.svg" alt="Galaxy Buds × Fedora: Samsung Seamless Codec on PipeWire, in one command" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Fedora-45-89b4fa?style=for-the-badge&labelColor=1e1e2e&logo=fedora&logoColor=cdd6f4" alt="Fedora 45">
  <img src="https://img.shields.io/badge/PipeWire-1.6-74c7ec?style=for-the-badge&labelColor=1e1e2e" alt="PipeWire 1.6">
  <img src="https://img.shields.io/badge/codec-SSC-a6e3a1?style=for-the-badge&labelColor=1e1e2e" alt="Codec: SSC">
  <img src="https://img.shields.io/badge/status-experimental-f9e2af?style=for-the-badge&labelColor=1e1e2e" alt="Experimental">
</p>

<p align="center">
  Galaxy Buds normally get only AAC from a Linux laptop.<br>
  This installer gives them <b>Samsung's own codec</b>, the one Galaxy phones use, in one command.
</p>

&nbsp;

It builds and installs the reverse-engineered PipeWire plugin from [lori28167/SamsungScalableCodec-linux](https://github.com/lori28167/SamsungScalableCodec-linux), which contains no Samsung code. This repo is only the installer; all credit for the codec work goes to that project.

## ✦ Install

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

## ✦ Profiles

| | Profile | Quality |
|---|---|---|
| 🟢 | **Samsung Scalable Codec (SSC)** | 44.1/48 kHz, up to 229 kbit/s. Default, preferred over AAC |
| 🟡 | **Samsung Scalable Codec UHQ (96 kHz)** | 96 kHz / 24-bit, up to 584 kbit/s. Experimental: start at low volume |

Pick one in **Settings → Sound → Output** (select the Buds, then the configuration).

## ✦ Commands

| Command | Action |
|---|---|
| `bash install.sh` | Build and install (run again after every PipeWire update) |
| `bash install.sh --status` | Show the codec in use |
| `bash install.sh --uninstall` | Remove the plugin, back to AAC |

## ✦ Good to know

> [!IMPORTANT]
> **Run it again after every PipeWire update.** The plugin is built against the installed PipeWire version; if the Buds suddenly show AAC, it needs rebuilding.

- If the Buds refuse the codec, PipeWire falls back to AAC/SBC on its own.
- **Tested:** Galaxy Buds3 Pro on Fedora 45 (GNOME 51, PipeWire 1.6.12). The plugin's author tested Buds3 Pro on Fedora 44. Other Buds are untested.
- It is high-resolution, not lossless: SSC is a lossy codec, on Galaxy phones too.
- The plugin installs as PipeWire's `aptx` plugin (Fedora ships none), so a real aptX plugin can't be installed alongside it.

## ✦ Disclaimer

Independent interoperability project, not affiliated with or endorsed by Samsung. Samsung, Galaxy Buds and Seamless Codec are trademarks of their owners. Experimental software; use at your own risk.

&nbsp;

<p align="center">
  <img src="https://img.shields.io/badge/themed%20in-Catppuccin%20Mocha-cba6f7?style=flat-square&labelColor=1e1e2e" alt="">
  <br>
  <sub>Made by Suhas Rahul Sachidanandan</sub>
</p>

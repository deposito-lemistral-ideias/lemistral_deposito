# Pets virtuais para GNU/Linux (lista atualizada)

Pets de área de trabalho disponíveis para sistemas GNU/Linux atuais. A instalação via
**apt/apt-get** vale para distribuições Debian/Ubuntu e derivadas; os demais exigem
build, Flatpak ou extensão de desktop.

## Clássicos via apt/apt-get (Debian/Ubuntu)

```bash
sudo apt update
sudo apt install oneko xpenguins
# ou, se preferir:
sudo apt-get update
sudo apt-get install oneko xpenguins
```

- **oneko** — gato que persegue o cursor do mouse. Comandos: `oneko`, `oneko -dog`,
  `oneko -tora`, `oneko -sakura`. No Debian, o binário pode ficar em
  `/usr/games/oneko` (fora do PATH padrão). Também disponível no Flatpak. X11.
- **xpenguins** — pinguins que caminham sobre as janelas, sobem e caem. Comando:
  `xpenguins`. Mantido pela Debian Games Team. X11.
- **xpet / saito** — pets antigos de X11/GTK; praticamente abandonados, só nostalgia.

## Shimeji (personagens que se movem pelas janelas)

- **Shimeji-Desktop** — fork mantido do Shimeji-ee, em Java, X11 (Windows/macOS/Linux).
  Build no site do projeto; não é pacote apt.
- **Extensão GNOME Shimeji** — roda no Wayland e no X11, sem Java; buscar em
  extensions.gnome.org.
- **Shijima-Qt** — reescrita para KDE Plasma 6/GNOME, **arquivada/descontinuada em 2026**.
- **wl_shimeji** — nativo para Wayland (layer-shell), Sway/Hyprland; pré-lançamento.

## Bongo Cat

- O original é só Windows/macOS. No Linux existem portas open-source, como o
  **wayland-bongocat** (overlay para Hyprland/Sway).

## Extensões de desktop GNOME (funcionam no Wayland)

- **Gnomelets** — personagens pixel que se movem pelas janelas (GNOME 45+).
- **PixelCat** — gato pixel para GNOME Shell (Wayland/X11).
- **oneko-wayland** — o oneko clássico recriado como extensão GNOME.
- Também: **Calico-Cat**, **TamaPet** (tamagotchi), **TypingPet-Linux**.

A instalação dessas é por extensão GNOME (loja de extensões ou build do repositório),
não por apt.

## KDE Plasma

- **KNeko** — gato estilo oneko via script KWin.
- **Widgets de pet do Plasma 6** — instaláveis como `.plasmoid`.

## Apps com build para Linux (AppImage/.deb/.rpm)

- **Neko** — nova versão do gato clássico, builds Intel/ARM.
- **WindowPet** — open-source, AppImage e .deb.
- **NekoAI** — pet com IA local (Ollama/NVIDIA NIM), Tauri + Rust.
- **VPet** — pet anime com "necessidades"; beta no Linux, limitações no Wayland nativo.
- **MiniCPM Desk Pet** — pet local-first com modelo MiniCPM5.
- **Desktamer** — pets pixel para cuidar (AppImage/.deb/.rpm), via XWayland.

## Não rodam no Linux

- **VPet-Simulator** — só Windows.
- **Desktop Mate** — Windows/macOS.
- **Desktop Goose** — Windows/macOS.
- **eSheep** — Windows.
- **Shimeji-ee original** — Windows.

## X11 vs Wayland

A maior parte desses pets é **X11**. No Wayland, app comum não pode ficar por cima nem
enxergar o cursor; dai a necessidade de extensão GNOME, widget KDE ou layer-shell
(Sway/Hyprland). Para saber a sessão:

```bash
echo $XDG_SESSION_TYPE
```

## Projetos deste repositório

- `pet_virtual.py` — pet em Python + Tkinter (PR #2).
- `ghost_autonomous.sh` — cursor fantasma autônomo que gera GIF animado (PR #4).
- `install.sh` — instalador seguro das dependências; com `INSTALL_PETS=1` também
  instala `oneko` e `xpenguins` via apt-get.

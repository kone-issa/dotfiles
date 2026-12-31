# dotfiles

Mes configs personnelles, Linux (WSL) et Windows.

## Contenu

- linux/.vimrc : config Vim
- linux/.bashrc : config Bash
- windows/VimKeyboard.ahk : remap CapsLock (tap = Esc, maintien = Ctrl, Shift+CapsLock = vrai CapsLock)

## Installation Linux

```bash
git clone https://github.com/kone-issa/dotfiles.git ~/dotfiles
ln -sf ~/dotfiles/linux/.vimrc ~/.vimrc
ln -sf ~/dotfiles/linux/.bashrc ~/.bashrc
```

Les liens symboliques font que modifier ~/.vimrc modifie directement celui des dotfiles.

## Installation Windows

Le script AutoHotkey tourne côté Windows, donc on copie le fichier :

```
cp ~/dotfiles/windows/VimKeyboard.ahk /mnt/c/Users/HP/Documents/AutoHotkey/
```

Puis relancer le script. Modifier toujours la version dans les dotfiles, jamais la copie Windows.

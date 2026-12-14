# Welcome to NVCHUD

This is my personal neovim configs which I've decided to publish it and make it easier for other users

NVCHUD is aimed for beginners and experienced devs who needs a preconfigured neovim setup.

These configs are inspired by LazyVim by Folke.

Blink.cmp takes a crap ton of time to compile so be patient

## Requirements: 
--------------------------------

- Neovim >= 0.11+ (I think)
- NerdFonts (any)
Optionals:
    - lazygit (fast way to handle git)
    - fd-find (used to find projects)
- Rustup[https://rustup.rs/]

## Installing:
-----------------------------------

Backing up your neovim config if you want to reuse it later:
```
    mv .config/nvim{,.bak}

    # this is optional:

    mv ~/.local/share/nvim{,.bak}
    mv ~/.local/state/nvim{,.bak}
    mv ~/.cache/nvim{,.bak}
```

Cloning the repository
```
    git clone --depth=1 https://github.com/IlAleph/NVChud ~/.config/nvim
```

And now run neovim and wait half a millennium
```
    nvim
```



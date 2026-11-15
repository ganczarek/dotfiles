# Dotfiles

This is a set of configuration files and scripts I use to customize my Linux systems.

# How to use

## Installation

```bash
sudo pacman -S chezmoi age age-plugin-yubikey
mkdir -p ~/.config/age
age-plugin-yubikey --identity > ~/.config/age/dotfiles-yk5c.txt
chezmoi init ganczarek --source ~/.dotfiles
```

```bash
yay -S aconfmgr
aconfmgr apply
```

## Home Manager

### Update configuration

```bash
home-manager switch
```

### Testing changes before activation

```bash
home-manager build

# inspect the output in result/ directory

# if all ok, activate the change
./result/activate
```

### Rollback

1. List all available generations

```bash
home-manager generations
```

2. Rollback to selected generation by activating it. For example:

```bash
/nix/store/21asgwplshcpw58bvz0nccdv82yqvg5v-home-manager-generation/activate
```

You can delete older generations using `home-manager expire-generations` command.

### Updating Home Manager

```bash
nix-channel --update
home-manager switch
```

Note: Above will update all Nix channels (so both `home-manager` and `nixpkgs`).
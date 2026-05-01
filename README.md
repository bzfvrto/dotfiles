# Personal dotfiles

This is my dotfiles used to setup my Mac. This project is heavily inspired from :

- Freekmurze (Spatie): https://github.com/freekmurze/dotfiles
- Driesvint: https://github.com/driesvints/dotfiles
- Holman: https://github.com/holman/dotfiles
- Mathiasbynens: https://github.com/mathiasbynens/dotfiles

## Usage

### Step 1 : clone repo

```bash
git clone git@github.com:bzfvrto/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### Step 2 : Configure git

> [!NOTE]
> All files in `~/.dotfiles/config/git/` are **gitignored** !

#### Add your main credentials

- Create `~/.dotfiles/config/git/.gitconfig-user`
- With following content

```txt
[user]
    name = <username>
    email = <your-email>
```

- Save and exit

#### Add extra git configuration (optional)

- Create `~/.dotfiles/config/git/.gitconfig-custom`
- Add your custom content
  **Example**

```yaml
[includeIf "gitdir:~/Work/<YOUR-COMPANY>/"]
    path = ~/.dotfiles/config/git/.gitconfig-<your-company>
```

### Step 3 : Run install script

```bash
bin/install     # initial installation
```

#### Or update package

```bash
bin/update      # update package
```

## Included libs

### Shell

- **Oh My ZSH**
- **direnv**

### Development

- **PHP**
- **Composer**
- **Node**
- **Laravel valet**
- **Java 8** & **Java 25**

### DevOps

- **Ansible**
- **Docker-desktop**
- **Terraform cli**

## Java

- **temurin 25**
- **zulu 8**

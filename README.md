# Dotfiles

## Installation

```bash
# dotfiles
cd $HOME
git init
git remote add origin git@github.com:bobuhiro11/dotfiles.git
git checkout -b main
git fetch --all
git reset --hard origin/main

# git
read -p 'mail address: ' email
cat <<EOF > $HOME/.gitconfig.local
[user]
  email = $email
EOF

# vim
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
vim -c PlugUpdate +quitall

# apm
mkdir -p "$HOME/.apm" "$HOME/.apm-local"
if [ ! -e "$HOME/.apm-local/apm.yml" ]; then
    cat > "$HOME/.apm-local/apm.yml" <<'EOF'
name: local
version: 1.0.0
dependencies:
  apm: []
EOF
fi

if [ ! -e "$HOME/.apm/apm.yml" ]; then
    cat > "$HOME/.apm/apm.yml" <<'EOF'
name: apm
version: 1.0.0
targets: [codex]
dependencies:
  apm:
    - ~/.apm-global
    - ~/.apm-local
EOF
fi

apm install -g
apm compile -g
```

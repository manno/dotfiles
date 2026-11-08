[ -x /opt/homebrew/bin/brew ] || return 0

# brew shellenv prepends its bin dirs; keep the order already set up
# so asdf shims from ext.zsh stay ahead of Homebrew
_path=($path)
eval $(/opt/homebrew/bin/brew shellenv)
path=($_path $path)
unset _path

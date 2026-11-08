# Darwin coreutils
prefix=${HOMEBREW_PREFIX:-/usr/local}
if [ -d "$prefix/opt/coreutils/libexec/gnubin" ]; then
    PATH="$prefix/opt/coreutils/libexec/gnubin:$PATH"
    MANPATH="$prefix/opt/coreutils/libexec/gnuman:$MANPATH"
fi

# asdf
if [ -x "$(command -v asdf)" ]; then
  path=("${ASDF_DATA_DIR:-$HOME/.asdf}/shims" $path)
fi

# direnv
if [ -x "$(command -v direnv)" ]; then
    eval "$(direnv hook zsh)"
fi

export PATH

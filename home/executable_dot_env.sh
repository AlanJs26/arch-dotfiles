#!/usr/bin/env sh

export ROFISTYLE="$HOME/.config/rofi/tokyonight"
export TOOLS="$HOME/.scripts/tools"
export BSPDIR="$HOME/.config/bspwm"
export BSPSETTINGS="$HOME/.scripts/settings.json"
export SCRIPTS="$HOME/.scripts"

topath=(
"$HOME/.local/share/gem/ruby/3.0.0/bin" # ruby
"$HOME/.dotnet/tools" # .NET Core SDK tools
"$SCRIPTS/bin"
"$SCRIPTS/bspwm-scripts"
"$TOOLS"
"$TOOLS/launch"
"$HOME/.config/bspwm"
"$HOME/.local/share/chezmoi/archdots"
"$HOME/.local/bin"
"$HOME/.cargo/bin"
"/opt/urserver"
"$HOME/.npm-global/bin"
)

for item in ${topath[@]}; do
	export PATH="$PATH:$item"
done

SSH_AUTH_SOCK="${XDG_RUNTIME_DIR}/ssh-agent.socket"

# export ARCHDOTS=dots

export VISUAL=nvim;
export EDITOR=nvim;
export FZF_DEFAULT_OPTS='--height 60% --border --exact' 

# Flutter and Android SDK
export ANDROID_HOME=$HOME/android-sdk
export PATH=$PATH:$ANDROID_HOME/platform-tools
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
export _JAVA_AWT_WM_NONREPARENTING=1

# atac
export ATAC_KEY_BINDINGS="$HOME/.config/atac/vim_key_bindings.toml"

export SDL_VIDEODRIVER=x11

if [ "$XDG_SESSION_TYPE" = "x11" ]; then
  fcitx_env=$(cat <<EOF
GTK_IM_MODULE=fcitx
QT_IM_MODULE=fcitx
XMODIFIERS="@im=fcitx"
GLFW_IM_MODULE=ibus
QT_QPA_PLATFORMTHEME=gtk2
EOF
)
  eval "$(cat <<<$fcitx_env|awk '!/^\s*#/'|xargs -i echo export {})"
  cat <<<$fcitx_env > ~/.config/environment.d/profile.conf
else
  echo " " >~/.config/environment.d/profile.conf
fi

## SECRETS

if which bws>/dev/null && which jq>/dev/null; then
    # deve conter esses exports
    # BW_SESSION -> para o bitwarden cli
    # BWS_ACCESS_TOKEN -> para o bitwarden secrets manager
    [ -f ~/.secrets.sh ] && source ~/.secrets.sh

    get_bws_token ()
    {
	secret="$(bws secret get $1)"
	echo "export $(echo $secret|jq -r .key)=\"$(echo $secret|jq -r .value)\""
    }

    tokens=(
      "a96bec90-6f6a-4635-8d4c-b4fb00f4875f"
    )

    for token in ${tokens[@]}; do
      eval $(get_bws_token $token)
    done
fi

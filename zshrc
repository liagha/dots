fpath=(~/.zsh/completions $fpath)

ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

fpath=(~/.zsh_functions $fpath)

export HISTFILE="${ZDOTDIR}/history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY
setopt AUTO_CD
setopt EXTENDED_GLOB
setopt INTERACTIVE_COMMENTS
setopt PROMPT_SUBST

for module in completion vi prompt aliases fzf zoxide; do
    [[ -f "$ZDOTDIR/$module.zsh" ]] && source "$ZDOTDIR/$module.zsh"
done

export PATH="$HOME/.local/bin:$PATH"

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
# <<< grok installer <<<

export PATH="$HOME/.opencode/bin:$PATH"

export PATH="$HOME/.gapcode/bin:$PATH"

# kimi-code
export PATH="$HOME/.kimi-code/bin:$PATH"

. "$HOME/.config/laravel-cli/env.sh"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bun completions
[ -s "/home/alee/.bun/_bun" ] && source "/home/alee/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export PATH="$HOME/.zigup:$HOME/.zig:$PATH"
export PATH="$HOME/.blood/bin:$PATH"

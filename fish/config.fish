# ============ 1. Terminal ============
if not infocmp $TERM >/dev/null 2>&1
    set -gx TERM xterm-256color
end
set -g fish_greeting ''

# ============ 2. PATH (first listed wins), deduplicated ============
set -gx PATH $HOME/.local/bin $HOME/bin $HOME/.cargo/bin /opt/homebrew/bin /opt/homebrew/sbin $PATH $HOME/.lmstudio/bin
set -gx PATH (printf '%s\n' $PATH | awk '!seen[$0]++')

# ============ 3. Environment ============
set -gx EDITOR vim
set -gx VISUAL vim
set -gx HOMEBREW_CASK_OPTS "--appdir=$HOME/Applications/apps"
set -gx HOMEBREW_NO_ASK 1
set -gx GLAZE_SDK_PATH "$HOME/Library/Application Support/app.glaze.macos.main/sdk/current"
# Secrets live outside ~/.config so csync never pushes them
test -f ~/.secrets.fish; and source ~/.secrets.fish

# ============ 4. Interactive setup ============
if status is-interactive
    if test "$TERM_PROGRAM" = ghostty; and command -q fastfetch
        fastfetch
    end

    # vi mode FIRST: later tools bind their keys into it
    fish_vi_key_bindings
    set -g fish_escape_delay_ms 10
    set -g fish_cursor_default block
    set -g fish_cursor_insert line
    set -g fish_cursor_replace_one underscore
    bind -M insert \e\[Z forward-word   # Shift+Tab: accept one suggested word

    # Order matters: Atuin after fzf so Atuin owns Ctrl-R
    set -gx FZF_DEFAULT_OPTS_FILE "$HOME/.config/fzf/catppuccin-mocha"
    if command -q fzf
        if command -q fd
            set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
            set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
            set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
        end
        set -gx FZF_CTRL_T_OPTS "--preview 'bat --color=always --line-range :200 {}'"
        set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --level=2 --color=always {}'"
        set -gx FZF_CTRL_R_COMMAND ''
        fzf --fish | source
        set -e FZF_CTRL_R_COMMAND
    end
    command -q zoxide; and zoxide init fish | source
    if command -q atuin
        set -gx ATUIN_NOBIND true
        atuin init fish | source
        set -e ATUIN_NOBIND
        bind \cr _atuin_search
        bind -M insert \cr _atuin_search
    end
    command -q direnv; and direnv hook fish | source
end

# ============ Pure colours ============
set -U pure_color_current_directory '#00a896'
set -U pure_color_git_branch '#00a896'
set -U pure_color_git_dirty '#ff7b00'
set -U pure_color_git_unpushed_commits '#ff7b00'
set -U pure_color_git_unpulled_commits '#ff7b00'
set -U pure_color_prompt_on_success '#ff7b00'
set -U pure_color_command_duration '#ff7b00'
set -U pure_color_prompt_on_error '#ff5555'

# ============ 5. Aliases ============
if command -q eza
    alias ls 'eza -1 --group-directories-first'
    alias ll 'eza -lah --git --group-directories-first'
    alias lt 'eza --tree --level=2'
end
command -q bat; and alias cat 'bat --paging=never'
alias markedit 'open -a Markedit.app'
alias yz yazi
alias ge 'ghostty +edit-config'
alias vz 'vim ~/.config/zsh/zshrc'
alias vf 'vim ~/.config/fish/config.fish'
alias fdt 'fd -e dmg . ~/Downloads -X trash'
alias csync 'git -C ~/.config add -A && git -C ~/.config commit -m "Update config" && git -C ~/.config push'

# ============ 6. Functions ============
function mkcd
    mkdir -p $argv[1]; and cd $argv[1]
end

function fe
    set -l file (fzf --query="$argv[1]" --preview 'bat --color=always --line-range :200 {} 2>/dev/null || cat {}')
    test -n "$file"; and $EDITOR "$file"
end

function fo
    set -l file (fd . ~ --type f --exclude Library --exclude node_modules | fzf)
    test -n "$file"; and open "$file"
end

function ff
    set -l file (fd . ~ --exclude Library --exclude node_modules | fzf)
    test -n "$file"; and open -R "$file"
end

function fcd
    set -l dir (fd --type d --hidden --exclude .git . ~ | fzf)
    test -n "$dir"; and cd "$dir"
end

function buf
    set -l p (brew leaves | fzf)
    test -n "$p"; and brew uninstall $p
end

function buzf
    set -l p (brew list --cask | fzf)
    test -n "$p"; and brew uninstall --zap $p
end

function fquit
    set -l app (osascript -e 'tell app "System Events" to get name of every process whose background only is false' | tr ',' '\n' | sed 's/^ //' | fzf)
    test -n "$app"; and osascript -e "quit app \"$app\""
end

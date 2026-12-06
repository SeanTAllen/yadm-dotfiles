# editor
set -gx EDITOR 'helix'

# allow GPG to prompt for passphrase
set -x GPG_TTY (tty)

## abbreviations

# git
abbr add      'git add'
abbr amend    'git amend'
abbr amne     'git amne'
abbr branches 'git branches'
abbr ci       'git ci'
abbr co       'git co'
abbr di       'git diff'
abbr diw      'git diw'
abbr fetch    'git fetch'
abbr log      'git log'
abbr merge    'git merge'
abbr pn       'git push --set-upstream origin (git rev-parse --abbrev-ref HEAD)'
abbr pom      'git pom'
abbr pull     'git pull'
abbr push     'git push'
abbr pwl      'git pwl'
abbr remote   'git remote'
abbr remotes  'git remotes'
abbr reset    'git reset --hard'
abbr st       'git status'
abbr tag      'git tag'
abbr tags     'git tags'
abbr upstream 'git upstream'

# yadm
abbr yadd     'yadm add'
abbr yci      'yadm commit'
abbr ypull    'yadm pull'
abbr ypush    'yadm push'
abbr yst      'yadm status'

# standard typos
abbr mkidr     mkdir

# make ls not awful
abbr ls       'ls -v --color'

# make sure we are using vim
abbr vi       vim

# shorten helix
abbr hx       helix

## path
set -gx PATH /usr/local/share/dotnet/ /opt/homebrew/bin $HOME/.local/share/ponyup/bin $HOME/bin $HOME/.local/bin $PATH

## turn off fish greeting
set fish_greeting

if status is-interactive
  # Commands to run in interactive sessions go here
  # setup atuin
  atuin init fish | source
  # turn on starship for prompt
  starship init fish | source
  # turn on zoxide for "cd" replacement
  zoxide init fish | source

  ## windows: alt+shift+backspace, mac: opt+shift+backspace
  bind alt-shift-backspace backward-kill-word
  bind alt-backspace backward-kill-word
  ## ctrl+backspace
  bind ctrl-h backward-kill-word
  bind . 'expand-dot-to-parent-directory-path'

  bind \x18 clear-commandline

  # ctrl-z can also bring a backgrounded application back
  bind \cz 'fg 2>/dev/null; commandline -f repaint'
end

# claude fix
set -gx CLAUDE_CODE_DISABLE_ADAPTIVE_THINKING 1

set -gx SESSION_ARCHIVE_REMOTE git@github.com:SeanTAllen/agent-sessions.git

find_git_branch() {
  local branch
  if branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null); then
    git_branch="[$branch]"
  elif branch=$(git rev-parse --short HEAD 2>/dev/null); then
    git_branch="[detached:$branch]"
  else
    git_branch=''
  fi
}

find_git_dirty() {
  if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
    git_dirty='*'
  else
    git_dirty=''
  fi
}

case ";${PROMPT_COMMAND:-};" in
  *';find_git_branch; find_git_dirty;'*) ;;
  *) PROMPT_COMMAND="find_git_branch; find_git_dirty${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac

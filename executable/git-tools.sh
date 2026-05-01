# ~/.bash_scripts/git-tools.sh
# ----------------------------
# Personnal bash scripts related to git

GREEN="\033[0;32m"
RED="\033[0;31m"
RESET="\033[0m"

check_merge_conflicts() {
  local TARGET=$1
  local SOURCE=$2
  local FILES
  local CTX_LENGTH=$3

  if [ ! $TARGET ] || [ ! $SOURCE ];
  then
    echo "Target branch and source branch must be defined"
    return;
  fi

  FILES=$(git merge-tree $(git merge-base $TARGET $SOURCE) $TARGET $SOURCE \
    | grep -C 3 '^changed in both' \
    | grep 'their' \
    | awk '{print $4}')

  if [ -z "$FILES" ]; then
    echo -e "${GREEN}✅ No conflict merging $TARGET in $SOURCE ${RESET}"
  else
    echo "${RED}🚨 Conflict merging $TARGET in $SOURCE :${RESET}"
    echo "$FILES" | sed 's/^/   - /'
  fi

  if [ $CTX_LENGTH ] && [ $CTX_LENGTH -ge 1 ]; then
    echo -e "${RED}Conflict context:${RESET}"
    git merge-tree $(git merge-base $TARGET $SOURCE) $TARGET $SOURCE | grep -C $CTX_LENGTH '<<<<<<<'
  fi
}

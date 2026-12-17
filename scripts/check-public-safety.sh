#!/usr/bin/env bash
# Fails if tracked files contain secret-shaped strings, provider identifiers or personal emails.
# Public repository rule (docs/ENGINEERING.md): no secrets, IDs, dashboard URLs or personal data in Git.
# Run from the repository root: scripts/check-public-safety.sh [path ...]
set -u
paths=("$@"); [ ${#paths[@]} -eq 0 ] && paths=(.)
patterns=(
  'BEGIN [A-Z ]*PRIVATE KEY'
  'sk_(live|test)_[A-Za-z0-9]{10,}'
  'pk_live_[A-Za-z0-9]{20,}'
  'ghp_[A-Za-z0-9]{20,}'
  'github_pat_[A-Za-z0-9_]{20,}'
  're_[A-Za-z0-9]{24,}'
  'npg_[A-Za-z0-9]{8,}'
  'postgres(ql)?://[^ <"]+:[^ <@"]+@'
  'eyJ[A-Za-z0-9_-]{30,}[.][A-Za-z0-9_-]{20,}'
  'prj_[A-Za-z0-9]{10,}'
  'team_[A-Za-z0-9]{10,}'
  'app_[A-Za-z0-9]{20,}'
  'ins_[A-Za-z0-9]{20,}'
  'console[.]neon[.]tech/app'
  'dashboard[.]clerk[.]com/apps'
  'vercel[.]com/[a-z0-9-]+/[a-z0-9-]+/'
)
fail=0
for p in "${patterns[@]}"; do
  if grep -rInE --exclude-dir=.git --exclude-dir=node_modules --exclude=check-public-safety.sh --exclude='*lock*' -e "$p" "${paths[@]}" ; then
    echo "::error::public-safety: pattern matched: $p"; fail=1
  fi
done
# Personal email addresses (allow noreply and example domains)
if grep -rInEo --exclude-dir=.git --exclude-dir=node_modules --exclude=check-public-safety.sh --exclude='*lock*' '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+[.][A-Za-z.]+' "${paths[@]}" | grep -vE '@(users[.]noreply[.]github[.]com|example[.](com|org)|noreply[.])|noreply@' ; then
  echo "::error::public-safety: email address found"; fail=1
fi
if git ls-files --error-unmatch .env >/dev/null 2>&1; then echo "::error::public-safety: .env is tracked"; fail=1; fi
[ $fail -eq 0 ] && echo "public-safety: clean"
exit $fail

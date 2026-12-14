#!/usr/bin/env bash
# Made by Ali Ashfaq
# Saare blockchain assignments ek hi command se test karo:
#   bash test-all.sh
# Har assignment ka result aur akhir mein summary nazar aayegi.

set -u
cd "$(dirname "$0")"

if ! command -v forge >/dev/null 2>&1; then
  echo "Forge nahi mila. Pehle Foundry install karo:"
  echo "  curl -L https://foundry.paradigm.xyz | bash"
  echo "  foundryup"
  exit 1
fi

pass=0
fail=0
failed_list=""

# Folder names mein spaces hain, is liye find + sort -V use karo
while IFS= read -r dir; do
  if [ ! -f "$dir/foundry.toml" ]; then
    echo "SKIP  $dir (theory assignment, code nahi hai)"
    continue
  fi
  echo ""
  echo "===== $dir ====="
  (
    cd "$dir" || exit 1
    if grep -rq "forge-std" src test script 2>/dev/null && [ ! -d "lib/forge-std" ]; then
      echo "forge-std install kar raha hoon..."
      forge install --no-git foundry-rs/forge-std || exit 1
    fi
    forge test
  )
  if [ $? -eq 0 ]; then
    echo "PASS  $dir"
    pass=$((pass + 1))
  else
    echo "FAIL  $dir"
    fail=$((fail + 1))
    failed_list="$failed_list $dir"
  fi
done <<EOF
$(find . -maxdepth 1 -type d -name "Assignment *" | sed 's|^\./||' | sort -V)
EOF

echo ""
echo "================ SUMMARY ================"
echo "Passed assignments: $pass"
echo "Failed assignments: $fail"
if [ "$fail" -gt 0 ]; then
  echo "Failed:$failed_list"
  exit 1
fi
echo "Saare assignments sahi chal rahe hain. Made by Ali Ashfaq"

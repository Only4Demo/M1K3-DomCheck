# AI GENERATED (Created with AI assistance)
# 3. Set RDAP Domain-Check
domcheckset() {
  if [ $# -eq 0 ]; then
    echo "Verwendung: domcheckset <name1> [name2 ...]"
    return 1
  fi
  local default_tlds=("de" "com" "net" "org" "info" "eu" "bayern")
  for name in "$@"; do
    local base="${name%%.*}"
    for tld in "${default_tlds[@]}"; do
      domcheckall "${base}.${tld}"
    done
  done
}

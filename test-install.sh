#!/bin/sh
set -eu
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
# Simulate a clean machine, stop at attach, never access a real installation.
sed 's/^app=$(find_app || true)$/app=/' install.sh > "$dir/install.sh"
grep -qx app= "$dir/install.sh"
cat > "$dir/curl" <<'EOF'
#!/bin/sh
case "$6" in
  */appcast.xml) echo '<sparkle:shortVersionString>1.2.3</sparkle:shortVersionString>' > "$5";;
  */v1.2.3/Thermo-1.2.3-SHA256SUMS.txt) echo "$HASH  Thermo-1.2.3.dmg" > "$5";;
  */Thermo-1.2.3.dmg|custom) printf fixture > "$5";;
  *) exit 2;;
esac
EOF
cat > "$dir/hdiutil" <<'EOF'
#!/bin/sh
if [ "$1" = attach ]; then echo attach; fi
exit 1
EOF
printf '#!/bin/sh\necho Darwin\n' > "$dir/uname"
chmod +x "$dir/curl" "$dir/hdiutil" "$dir/uname"
export PATH="$dir:$PATH"
unset THERMO_DMG_URL THERMO_DMG_SHA256
check() {
  want=$1; shift
  if env "$@" sh "$dir/install.sh" > "$dir/log" 2>&1; then exit 1; fi
  grep -q "$want" "$dir/log" || { cat "$dir/log"; exit 1; }
  if [ "$want" != attach ] && grep -q attach "$dir/log"; then exit 1; fi
}
good=$(printf fixture | shasum -a 256 | awk '{print $1}')
bad=$(printf altered | shasum -a 256 | awk '{print $1}')
check attach HASH="$good"
check mismatch HASH="$bad"
check digest HASH=""
check digest THERMO_DMG_URL=custom
check attach THERMO_DMG_URL=custom THERMO_DMG_SHA256="$good"
check mismatch THERMO_DMG_URL=custom THERMO_DMG_SHA256="$bad"

# Even a matching digest cannot authorize mounting after a verifier error.
cat > "$dir/shasum" <<'SH'
#!/bin/sh
/usr/bin/shasum "$@" || exit 1
exit 1
SH
chmod +x "$dir/shasum"
check 'verification failed' HASH="$good"
check 'verification failed' THERMO_DMG_URL=custom THERMO_DMG_SHA256="$good"

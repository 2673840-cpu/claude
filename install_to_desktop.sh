#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

resolve_desktop_dir() {
  if command -v xdg-user-dir >/dev/null 2>&1; then
    local xdg_dir
    xdg_dir="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
    if [ -n "${xdg_dir:-}" ] && [ "$xdg_dir" != "$HOME" ]; then
      echo "$xdg_dir"
      return
    fi
  fi

  if [ -d "$HOME/Desktop" ]; then
    echo "$HOME/Desktop"
    return
  fi

  if [ -d "$HOME/桌面" ]; then
    echo "$HOME/桌面"
    return
  fi

  echo "$HOME/Desktop"
}

DESKTOP_DIR="$(resolve_desktop_dir)"
TARGET_DIR="$DESKTOP_DIR/小红书文案生成器"

mkdir -p "$TARGET_DIR"
cp "$SCRIPT_DIR/index.html" "$TARGET_DIR/index.html"

LAUNCHER_PATH="$DESKTOP_DIR/小红书文案生成器.command"
cat > "$LAUNCHER_PATH" <<LAUNCHER
#!/usr/bin/env bash
set -euo pipefail
xdg-open "$TARGET_DIR/index.html" >/dev/null 2>&1 || true
LAUNCHER
chmod +x "$LAUNCHER_PATH"

echo "已安装到桌面目录：$DESKTOP_DIR"
echo "页面文件：$TARGET_DIR/index.html"
echo "启动器：$LAUNCHER_PATH"

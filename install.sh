#!/usr/bin/env bash
# Cài Camoufox + công cụ camoufox-profile cho người dùng hiện tại (không cần sudo).
# Chạy từ thư mục đã tải:  bash install.sh
# Hoặc cài thẳng từ GitHub:
#   curl -fsSL https://raw.githubusercontent.com/quynhnhu114177-dotcom/camoufox-kit/main/install.sh | bash
# Chạy lại nhiều lần cũng được (dùng để cập nhật).
set -euo pipefail

RAW_URL="https://raw.githubusercontent.com/quynhnhu114177-dotcom/camoufox-kit/main"
KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
if [ ! -f "$KIT_DIR/camoufox-profile" ]; then
    # Chạy qua curl | bash: tải công cụ về thư mục tạm
    KIT_DIR="$(mktemp -d)"
    trap 'rm -rf "$KIT_DIR"' EXIT
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$RAW_URL/camoufox-profile" -o "$KIT_DIR/camoufox-profile"
    else
        wget -qO "$KIT_DIR/camoufox-profile" "$RAW_URL/camoufox-profile"
    fi
fi
VENV="$HOME/.venvs/camoufox"
BIN="$HOME/.local/bin"
ICON_DIR="$HOME/.local/share/icons"

say() { printf '\n==> %s\n' "$*"; }

# 1. Môi trường Python riêng
say "Tạo môi trường Python ở $VENV"
if command -v uv >/dev/null 2>&1 || [ -x "$HOME/.local/bin/uv" ]; then
    UV="$(command -v uv || echo "$HOME/.local/bin/uv")"
    [ -x "$VENV/bin/python" ] || "$UV" venv "$VENV"
    "$UV" pip install --python "$VENV/bin/python" -U "camoufox[geoip]" requests
else
    if ! python3 -m venv --help >/dev/null 2>&1; then
        echo "Thiếu python3-venv. Chạy:  sudo apt install -y python3-venv   rồi chạy lại install.sh" >&2
        exit 1
    fi
    [ -x "$VENV/bin/python" ] || python3 -m venv "$VENV" || {
        echo "Không tạo được venv. Chạy:  sudo apt install -y python3-venv   rồi chạy lại install.sh" >&2
        exit 1
    }
    "$VENV/bin/python" -m pip install -q -U pip
    "$VENV/bin/python" -m pip install -U "camoufox[geoip]" requests
fi

# 2. Tải trình duyệt Camoufox (~1.3 GB, chỉ tải lần đầu)
say "Tải trình duyệt Camoufox (lần đầu khoảng 1.3 GB)"
"$VENV/bin/python" -m camoufox fetch

# 3. Cài công cụ camoufox-profile
say "Cài lệnh camoufox-profile vào $BIN"
mkdir -p "$BIN"
sed "1s|.*|#!$VENV/bin/python|" "$KIT_DIR/camoufox-profile" > "$BIN/camoufox-profile"
chmod 700 "$BIN/camoufox-profile"

# 4. Icon Camoufox cho biểu tượng desktop / Dock
say "Cài icon"
mkdir -p "$ICON_DIR"
ICON_SRC="$(find -L "$HOME/.cache/camoufox" -path '*chrome/icons/default/default128.png' 2>/dev/null | head -1)"
if [ -n "$ICON_SRC" ]; then
    cp "$ICON_SRC" "$ICON_DIR/camoufox.png"
else
    echo "  (không tìm thấy icon, biểu tượng sẽ dùng icon mặc định)"
fi

# 5. Kiểm tra
say "Kiểm tra"
"$VENV/bin/python" -c "import camoufox; print('  camoufox OK')"
"$BIN/camoufox-profile" list >/dev/null && echo "  camoufox-profile OK"

case ":$PATH:" in
    *":$BIN:"*) ;;
    *) echo
       echo "Lưu ý: $BIN chưa có trong PATH của terminal này."
       echo "Đăng xuất rồi đăng nhập lại Ubuntu (hoặc mở terminal mới) là gõ được lệnh camoufox-profile." ;;
esac

cat <<'EOF'

Xong! Tạo profile đầu tiên:
    camoufox-profile new <tên> "host:port:user:pass"
Xem README.md để biết thêm.
EOF

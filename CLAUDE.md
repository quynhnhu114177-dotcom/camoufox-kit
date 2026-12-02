# Hướng dẫn cho Claude Code: cài bộ Camoufox nhiều profile

Người dùng nói tiếng Việt. Trả lời bằng tiếng Việt, ngắn gọn, dễ hiểu (người dùng không
chuyên kỹ thuật).

## Khi người dùng nhờ cài đặt

1. Chạy `bash install.sh` trong thư mục này (hoặc lệnh `curl ... | bash` trong README) (chạy nền nếu cần, lần đầu tải ~1.3 GB, có
   thể mất vài phút). Không cần sudo.
   - Nếu script báo thiếu `python3-venv`: nhờ người dùng tự chạy
     `sudo apt install -y python3-venv` (cần mật khẩu của họ), rồi chạy lại.
2. Kiểm tra: `~/.local/bin/camoufox-profile list` chạy không lỗi.
3. Hỏi người dùng proxy để tạo profile đầu tiên, hoặc chỉ họ tự chạy:
   `camoufox-profile new <tên> "host:port:user:pass"`
   Tên profile: chữ không dấu, số, `-`, `_`.
4. Nhắc người dùng: nhấp đúp biểu tượng **Camoufox <tên>** trên desktop để mở; lần đầu
   chọn **Allow Launching**.

## Quy tắc

- **Không** in lại mật khẩu proxy trong câu trả lời; không ghi proxy vào file nào ngoài
  `~/camoufox-profiles/<tên>/settings.json` (công cụ tự làm, quyền 600).
- Không sửa `~/camoufox-profiles/<tên>/fingerprint.json` (giữ cố định "máy" của profile;
  đổi nó làm trang web thấy như máy khác và có thể bắt đăng nhập lại).
- Khi kill tiến trình để thử nghiệm, dùng pattern có neo `^...` — đừng dùng
  `pkill -f "<tên profile>"` vì sẽ khớp cả chính lệnh shell đang chạy.

## Cách công cụ hoạt động (để sửa lỗi)

- Python venv: `~/.venvs/camoufox`; trình duyệt: `~/.cache/camoufox`.
- `camoufox-profile open <tên>` mở Camoufox với `persistent_context=True`,
  `user_data_dir=~/camoufox-profiles/<tên>/browser`, `fingerprint_preset` lấy từ
  `fingerprint.json` (tạo ngẫu nhiên lần đầu, OS windows), `proxy` + `geoip=<ip>` từ
  `settings.json`, và ép `config={"timezone": ...}` theo múi giờ đa số các trang định vị IP (check_proxy)
  (GeoIP offline của Camoufox đôi khi sai thành phố).
- Mỗi profile có app_id Wayland `camoufox-<tên>` (`--name/--class`) khớp file
  `camoufox-<tên>.desktop` (`StartupWMClass`), để Dock hiện đúng icon.
- Mở từ biểu tượng (không có terminal): log ghi vào `~/camoufox-profiles/<tên>/launch.log`.
- Camoufox gốc gỡ hết công cụ tìm kiếm (mặc định "None" → 127.0.0.1, gõ chữ lên thanh địa
  chỉ không tìm được). `camoufox-profile open` tự sửa
  `~/.cache/camoufox/browsers/*/*/distribution/policies.json` để Google Search làm mặc
  định (hàm `ensure_search_engine`), mỗi lần mở — nên vẫn đúng sau khi cập nhật Camoufox.

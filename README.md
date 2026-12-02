# Camoufox nhiều profile cho Ubuntu

Mỗi profile = 1 proxy riêng + 1 "máy" riêng (dấu vân tay cố định) + giữ đăng nhập
giữa các lần mở + 1 biểu tượng riêng trên desktop/Dock.

Repo này **không chứa proxy, mật khẩu hay tài khoản nào**. Proxy nhập khi tạo profile.

## Cài nhanh nhất: nhắn Claude Code

Mở Claude Code trên máy Ubuntu và nhắn:

> Cài cái này: https://github.com/quynhnhu114177-dotcom/camoufox-kit — proxy của tôi là `host:port:user:pass`

### Hướng dẫn cho Claude Code (trợ lý AI đọc phần này)

Người dùng muốn cài bộ này và tạo profile với proxy họ đưa. Làm theo thứ tự:

1. Cài (không cần sudo; lần đầu tải trình duyệt ~1.3 GB, mất vài phút — chạy nền nếu
   cần):
   ```bash
   curl -fsSL https://raw.githubusercontent.com/quynhnhu114177-dotcom/camoufox-kit/main/install.sh | bash
   ```
   Nếu báo thiếu `python3-venv`: nhờ người dùng tự chạy
   `sudo apt install -y python3-venv` (cần mật khẩu của họ), rồi chạy lại lệnh cài.
2. Tạo profile với proxy người dùng đưa (tên mặc định `mail` nếu họ không nói tên; tên
   chỉ gồm chữ không dấu, số, `-`, `_`; nhiều proxy → mỗi proxy 1 profile):
   ```bash
   ~/.local/bin/camoufox-profile new mail "host:port:user:pass"
   ```
   Lệnh tự kiểm tra proxy và in ra IP, nơi, múi giờ. Báo lỗi proxy → nói người dùng
   kiểm tra lại proxy.
3. Báo người dùng bằng tiếng Việt, ngắn gọn: nhấp đúp biểu tượng **Camoufox <tên>** trên
   desktop để mở (lần đầu chọn **Allow Launching**); đăng nhập 1 lần là được lưu.

Quy tắc: không in lại mật khẩu proxy trong câu trả lời; không ghi proxy vào file nào
khác (công cụ tự lưu vào `~/camoufox-profiles/<tên>/settings.json`, quyền 600); không
sửa `fingerprint.json` của profile. Chi tiết kỹ thuật để sửa lỗi: xem `CLAUDE.md`.

## Tự cài bằng tay

```bash
curl -fsSL https://raw.githubusercontent.com/quynhnhu114177-dotcom/camoufox-kit/main/install.sh | bash
```

Hoặc:

```bash
git clone https://github.com/quynhnhu114177-dotcom/camoufox-kit.git && cd camoufox-kit && bash install.sh
```

Sau khi cài, nếu gõ `camoufox-profile` báo "command not found": mở terminal mới hoặc
đăng xuất/đăng nhập lại.

## Dùng

| Việc | Lệnh |
|---|---|
| Tạo profile mới (tự tạo biểu tượng desktop) | `camoufox-profile new mail "host:port:user:pass"` |
| Tạo profile với trang mở đầu khác | `camoufox-profile new shop1 "host:port:user:pass" https://www.facebook.com` |
| Mở profile | nhấp đúp biểu tượng **Camoufox <tên>** trên desktop, hoặc `camoufox-profile open mail` |
| Xem danh sách profile + IP | `camoufox-profile list` |
| Đổi proxy cho profile | `camoufox-profile proxy mail "host:port:user:pass"` |
| Kiểm tra lại vị trí/múi giờ của proxy | `camoufox-profile check mail` |
| Xóa profile | xóa thư mục `~/camoufox-profiles/<tên>` và file `~/Desktop/camoufox-<tên>.desktop`, `~/.local/share/applications/camoufox-<tên>.desktop` |

Proxy nhận các dạng: `host:port:user:pass`, `host:port`, `user:pass@host:port`,
`socks5://user:pass@host:port`.

## Lưu ý

- Mỗi profile chỉ mở 1 lần cùng lúc (trong đó mở bao nhiêu tab cũng được). Các profile
  khác nhau mở song song được.
- Mỗi profile nên dùng 1 IP riêng.
- `~/camoufox-profiles/<tên>/settings.json` chứa proxy + mật khẩu proxy — đừng gửi file
  này cho ai.
- Mở bằng biểu tượng mà không thấy gì: xem `~/camoufox-profiles/<tên>/launch.log`.
- Cập nhật: chạy lại lệnh cài.

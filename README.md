# smooth-remake

Bộ patch cho [Smooth](https://github.com/fursonek/smooth), thêm dần mode **Window Manager** kiểu
[niri](https://github.com/YaLTeR/niri). Repo này không chứa mã gốc: khi build, mã được tải từ repo gốc
tại commit ghim trong `upstream.env` rồi áp các file trong `patches/`.

## Trạng thái

| Giai đoạn | Nội dung | |
|---|---|---|
| 0 | Script và GitHub Actions | xong |
| 1 | Tắt tự cập nhật, hiện phiên bản `0.5.0-niri.N` | xong |
| 2 | Thử cách ẩn cửa sổ | đã có `hideprobe`, [chờ kết quả chạy thử](docs/stage2-probe.md) |
| 3 | Công tắc DE/WM, cột và cuộn | chưa |
| 4 | Phím điều khiển | chưa |
| 5 | Workspace dọc, nhiều màn hình | chưa |
| 6 | Cài đặt, gap, viền, cửa sổ nổi | chưa |
| 7 | Animation và overview | chưa |

**Hiện chưa có mode Window Manager.** Bản build giống Smooth gốc, trừ hai điểm ở giai đoạn 1.

## GitHub Actions

| Workflow | Chạy khi | Kết quả |
|---|---|---|
| `ci` | push lên `main`, pull request, chạy tay | artifact `smooth-niri-x64`, `hideprobe-x64`, `hideprobe-ci-report` |
| `release` | push tag `v0.5.0-niri.N`, hoặc chạy tay và nhập tag | release gồm exe, SHA-256, mã nguồn đã patch |
| `upstream-watch` | thứ Hai hằng tuần, chạy tay | một issue khi bản gốc có release mới |

Phát hành từ trang web: **Actions → release → Run workflow**, nhập `v0.5.0-niri.1`. Đừng tạo release
bằng tay trước, workflow sẽ tự tạo.

## Sửa patch trên máy

Cần Rust, Visual Studio C++ Build Tools và Git Bash.

```bash
bash scripts/prepare.sh            # tải mã gốc vào build/smooth và áp patch
# sửa trong build/smooth, rồi commit ở đó (mỗi commit là một patch)
bash scripts/refresh.sh            # ghi commit ngược lại vào patches/
bash scripts/build.sh              # fmt, clippy, test, build ra dist/
```

Lên bản gốc mới: sửa `UPSTREAM_COMMIT`, chạy `bash scripts/prepare.sh --force`. Nếu patch bị conflict,
sửa trong `build/smooth`, `git add`, `git am --continue`, rồi chạy `refresh.sh`.

## Lưu ý khi chạy thử

- Bản này dùng chung thư mục dữ liệu và cách cài đặt với Smooth gốc. Thoát bản gốc (`smooth --quit`)
  trước khi chạy.
- `smooth.exe --try` chạy cạnh taskbar thường, không chiếm phím. `smooth.exe --restore` hiện lại taskbar.

## Giấy phép

GPL-3.0, giống bản gốc. Xem [LICENSE](LICENSE).

# Giai đoạn 2: chạy thử `hideprobe`

`hideprobe` thử ẩn cửa sổ của chương trình khác bằng nhiều cách, khôi phục lại, rồi ghi báo cáo.

| Tên | Cách ẩn |
|---|---|
| `dwm` | `DwmSetWindowAttribute(DWMWA_CLOAK)`, dự kiến bị từ chối |
| `shell` | cloak qua COM của Explorer (`IApplicationView::SetCloak`), API không tài liệu |
| `park` | đẩy cửa sổ xuống hẳn dưới mọi màn hình |
| `minimize` | thu nhỏ |
| `hide` | `SW_HIDE` |
| `clip` | không ẩn hẳn, chỉ cắt còn nửa trái (để xem có làm được cột ló ra một phần không) |

Probe còn mở một cửa sổ nhỏ ở góc trên bên trái, hiện **thumbnail** của cửa sổ đang bị ẩn: bên trái là
cả cửa sổ, bên phải chỉ nửa phải. Nó cho biết switcher, overview và cột ló một phần có thể dùng hình
của cửa sổ ẩn hay không.

## Trước khi chạy

- **Lưu công việc đang dở.** Đây là công cụ thử, chưa từng chạy trên Windows 11.
- Thoát Smooth (`smooth --quit`) để thấy taskbar của Windows.
- Tải artifact `hideprobe-x64` từ **Actions → ci →** lần chạy mới nhất, giải nén vào một thư mục riêng.
  File không ký số nên SmartScreen có thể chặn: chọn **More info → Run anyway**.
- Mở sẵn, không thu nhỏ:
  - một app Win32 (File Explorer chẳng hạn)
  - một app Store/UWP (Calculator hoặc Settings)
  - một app Electron (VS Code, Discord)
  - trình duyệt đang phát video
  - một app chạy quyền admin (Task Manager)

## Lượt 1: hai cách nhiều triển vọng nhất

Mở terminal thường (không phải admin) trong thư mục đó:

```
.\hideprobe.exe --methods shell,park
```

Gõ số của các cửa sổ muốn thử, cách nhau bằng dấu cách. Với mỗi cách, probe làm hai phần:

1. **Tự đo** (đừng bấm gì): ẩn, khôi phục, so kích thước, vị trí, maximize và z-order. Lặp lại khi cửa sổ
   maximize.
2. **Bạn xem**: nhấn Enter để ẩn lại, xem màn hình, taskbar, Alt+Tab và thumbnail, rồi trả lời. Nhấn
   Enter là bỏ qua câu đó. Trả lời xong câu cuối thì cửa sổ được khôi phục.

Cuối cùng probe tự kill chính nó lúc đang ẩn cửa sổ thử, để kiểm tra guard và `--restore`. Phần này không
cần làm gì.

## Lượt 2: các cách còn lại

```
.\hideprobe.exe --methods dwm,minimize,hide
.\hideprobe.exe --methods clip
```

Lượt này chỉ cần chọn trình duyệt và app Electron.

## Lượt 3: hai tình huống xấu

1. **Kill bằng tay.** Chạy `.\hideprobe.exe --hold shell`, chọn một cửa sổ. Ở terminal khác chạy
   `taskkill /F /PID <số probe in ra>`. Cửa sổ có tự quay lại không?
2. **Explorer khởi động lại.** Chạy `.\hideprobe.exe --hold shell`, chọn một cửa sổ. Trong Task Manager,
   restart **Windows Explorer**, đợi taskbar hiện lại, rồi nhấn Enter. Cửa sổ có quay lại không?

Nếu có hai màn hình khác tỉ lệ scale, chạy lượt 1 với cửa sổ đặt trên màn hình phụ.

## Nếu có cửa sổ không quay lại

```
.\hideprobe.exe --restore
```

Những gì đang bị ẩn được ghi ở `%LOCALAPPDATA%\Smooth\hideprobe-hidden.jsonl`. Đừng xóa file này khi
còn cửa sổ bị ẩn.

## Gửi lại cho mình

- `hideprobe-report.md` (nằm trong thư mục bạn chạy, các lượt được ghi nối tiếp). **File có chứa tiêu đề
  cửa sổ**, hãy xem lại và xóa phần riêng tư trước khi gửi.
- Kết quả hai tình huống ở lượt 3.
- Nếu tiện, artifact `hideprobe-ci-report` của lần chạy CI.

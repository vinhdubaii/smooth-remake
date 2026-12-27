# Giai đoạn 3: thử mode Window Manager trên Windows

Phần toán bố cục có unit test. Phần làm việc với cửa sổ thật **chưa được chạy trên Windows lần nào**,
nên lần thử đầu hãy lưu hết công việc và chỉ mở những cửa sổ không quan trọng.

## Trước khi thử

1. Chờ workflow `ci` chạy xong, tải artifact `smooth-niri-x64`.
2. Thoát bản Smooth đang chạy (`smooth --quit`).
3. Nhớ lệnh cứu: `smooth.exe --restore` (gõ được trong Win+R với đường dẫn đầy đủ). Lệnh này hiện lại
   taskbar và mọi cửa sổ đang bị ẩn.
4. Chạy `smooth.exe` (không dùng `--try`), mở Settings → General → Mode → **Window Manager**.

## Kiểm tra

Đánh dấu đạt/không đạt, ghi lại điều thấy khác.

| # | Làm gì | Mong đợi |
|---|---|---|
| 1 | Bật mode khi đang có 3–4 cửa sổ | Xếp thành cột rộng nửa màn hình, cao hết phần trên bar; cửa sổ đang phóng to trở về thành cột |
| 2 | Mở thêm cửa sổ | Đứng bên phải cửa sổ đang chọn, cửa sổ khác giữ nguyên cỡ, khung nhìn cuộn tới nó |
| 3 | Alt+Tab tới cửa sổ đã cuộn khuất | Khung nhìn cuộn tới nó. Ảnh thu nhỏ của cửa sổ khuất có hiện không? |
| 4 | Bấm vào cửa sổ chỉ thấy một phần | Cuộn vào sau khi nhả chuột, không bôi đen hay kéo nhầm |
| 5 | Đóng cửa sổ đang chọn | Chọn cửa sổ kế bên, không nhảy tới cửa sổ lạ |
| 6 | Thu nhỏ rồi mở lại từ bar | Các cột dồn lại, rồi cửa sổ trở về chỗ cũ |
| 7 | Phóng to, bỏ phóng to; xem video toàn màn hình, F11 | Phóng to/toàn màn hình không bị kéo về cột; thoát ra thì về cột |
| 8 | Kéo thanh tiêu đề sang chỗ khác; kéo cạnh | Cột đổi vị trí; cột đổi độ rộng và giữ độ rộng đó |
| 9 | Hộp thoại Save As, cửa sổ công cụ, cửa sổ không đổi cỡ được | Không bị đụng tới |
| 10 | Trình duyệt đang phát video, Spotify, Settings, Explorer, Terminal | Cuộn đi rồi cuộn lại: không đen, không đứng hình, âm thanh không ngắt |
| 11 | Task Manager chạy quyền admin | Để yên, không vào cột |
| 12 | Đổi Mode về **Desktop** | Mọi cửa sổ hiện lại và nằm trên màn hình |
| 13 | Thoát Smooth (`smooth --quit`) khi đang có cửa sổ khuất | Mọi cửa sổ hiện lại |
| 14 | Task Manager → Details, chỉ End task tiến trình `smooth.exe` chính (tiến trình kia là guard, nhỏ hơn) | Guard hiện lại mọi cửa sổ và taskbar, không cần làm gì |
| 15 | `taskkill /F /IM smooth.exe` (giết cả guard) | Cửa sổ khuất vẫn ẩn; `smooth --restore` hoặc lần chạy sau hiện lại đủ |
| 16 | `taskkill /F /IM explorer.exe`, rồi `start explorer`; sau đó đổi về Desktop | Không cửa sổ nào bị mất |
| 17 | Sang virtual desktop khác rồi quay lại; thử cả đổi Mode khi đang ở desktop kia | Cửa sổ không tự nhảy desktop, không bị mất |
| 18 | Nhiều màn hình, khác tỉ lệ phóng; rút rồi cắm lại | Mỗi màn hình một dải riêng; cửa sổ không lấn sang màn hình khác; cắm lại thì về chỗ cũ |
| 19 | Vào game toàn màn hình rồi thoát | Game không bị đụng; thoát ra bố cục vẫn đúng |

Máy chỉ có một màn hình thì bỏ qua mục 18.

## Nếu có lỗi

- Chạy `smooth.exe --restore` trước.
- Báo lại số mục, việc đã làm, và file `crash.txt` hoặc `wm-hidden.jsonl` (nếu có) trong
  `%LOCALAPPDATA%\Smooth`.

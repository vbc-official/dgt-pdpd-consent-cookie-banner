---
name: dgt-pdpd-consent-cookie-banner
description: >-
  Kích hoạt khi: Website, ứng dụng di động cần nâng cấp biểu mẫu đăng ký, Cookie Banner và Chính sách bảo mật theo Luật Bảo vệ dữ liệu cá nhân 2025. Thiết kế luồng thu thập sự đồng ý (Consent) đúng chuẩn tự nguyện, tách bạch theo từng mục đích, xây dựng Cookie Banner không ép buộc và quy trình thực hiện quyền rút lại sự đồng ý, xóa dữ liệu trong 72 giờ. Đầu ra: Thông báo xử lý dữ liệu cá nhân (Privacy Notice) chuẩn ngôn ngữ dễ hiểu, đầy đủ thành phần luật định.
---

# Thiết kế cơ chế xin sự đồng ý tách bạch, Cookie Banner và quyền xóa dữ liệu

> **Nhóm chuyên môn:** TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân | **Repository:** `vbc-official/dgt-pdpd-consent-cookie-banner`

## 1. Khi nào kích hoạt
- Website, ứng dụng di động cần nâng cấp biểu mẫu đăng ký, Cookie Banner và Chính sách bảo mật theo Luật Bảo vệ dữ liệu cá nhân 2025.
- Đội ngũ sản phẩm cần loại bỏ cơ chế im lặng là đồng ý hoặc gộp chung điều khoản sử dụng với đồng ý xử lý dữ liệu cá nhân.
- Xây dựng tính năng tự phục vụ (Privacy Center) để người dùng xem, chỉnh sửa, rút lại đồng ý và yêu cầu xóa tài khoản/dữ liệu.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Bảo vệ dữ liệu cá nhân 2025 - điều kiện hợp lệ của sự đồng ý (tự nguyện, biết rõ, tách bạch, không mặc định tích sẵn) và quyền của chủ thể dữ liệu.
- Nghị định hướng dẫn về thông báo xử lý dữ liệu cá nhân và thời hạn 72 giờ đáp ứng yêu cầu cung cấp/xóa/hạn chế xử lý dữ liệu.
- Nguyên tắc Privacy by Design và minh bạch theo dõi trực tuyến (Cookie & SDK).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh sách điểm thu thập dữ liệu** | Các form đăng ký, checkout, chatbox, form tuyển dụng, landing page và SDK theo dõi trên web/app. |
| **Danh mục Cookie & Tracker** | Phân loại Cookie thiết yếu (Essential), Phân tích (Analytics) và Tiếp thị/Quảng cáo (Marketing). |
| **Kênh tiếp nhận yêu cầu quyền** | Email DPO, form yêu cầu trực tuyến hoặc nút Xóa tài khoản trong ứng dụng. |
| **Kiến trúc lưu trữ Consent Log** | Cách ghi nhận timestamp, IP/UserID, phiên bản chính sách và lựa chọn cụ thể của từng người dùng. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm toán toàn bộ điểm thu thập dữ liệu và Cookie/SDK
  - Quét toàn bộ cookie, pixel (Meta Pixel, Google Ads, TikTok Pixel) và SDK bên thứ ba đang chạy trước khi người dùng bấm đồng ý.
  - Phân loại mục đích xử lý dữ liệu: Mục đích cốt lõi thực hiện hợp đồng vs. Mục đích tiếp thị, cá nhân hóa, chia sẻ bên thứ ba.

### Bước 2: Thiết kế Thông báo xử lý dữ liệu và Checkbox đồng ý tách bạch
  - Hiển thị thông báo rõ: loại dữ liệu thu thập, mục đích, tổ chức xử lý, bên thứ ba liên quan và quyền của chủ thể dữ liệu.
  - Tạo các checkbox riêng biệt cho từng mục đích (đặc biệt tách riêng mục đích tiếp thị/quảng cáo và xử lý dữ liệu nhạy cảm), tuyệt đối không tích sẵn.

### Bước 3: Xây dựng Cookie Banner chuẩn pháp lý
  - Thiết kế Cookie Banner có 3 lựa chọn rõ ràng: Chấp nhận tất cả, Từ chối tất cả (trừ cookie thiết yếu) và Tùy chỉnh chi tiết.
  - Cấu hình kỹ thuật chặn kích hoạt các script Analytics/Marketing cho đến khi người dùng chủ động bấm đồng ý.

### Bước 4: Thiết lập cơ chế lưu trữ bằng chứng đồng ý (Consent Log)
  - Ghi log bất biến mỗi lần người dùng cấp hoặc rút lại sự đồng ý: UserID, thời gian, phiên bản Chính sách bảo mật, trạng thái từng mục đích.
  - Đảm bảo có thể trích xuất bằng chứng đồng ý trong vòng vài phút khi có tranh chấp hoặc thanh tra.

### Bước 5: Xây dựng luồng thực thi quyền rút lại đồng ý và xóa dữ liệu (SLA 72h)
  - Cung cấp nút Rút lại đồng ý / Yêu cầu xóa dữ liệu dễ tiếp cận tương đương lúc cấp đồng ý.
  - Thiết lập quy trình tự động hoặc bán tự động xác minh chủ thể và xóa/ẩn danh dữ liệu trên cả hệ thống chính lẫn bên thứ ba trong vòng 72 giờ.

## 5. Công thức & Quy tắc kiểm soát
- Quy tắc Im lặng != Đồng ý: Không có hành động tích chọn chủ động đồng nghĩa với việc KHÔNG được phép xử lý dữ liệu ngoài phạm vi miễn trừ luật định.
- SLA thực thi quyền: Phản hồi và thực hiện yêu cầu cung cấp, chỉnh sửa, hạn chế hoặc xóa dữ liệu trong vòng 72 giờ kể từ khi nhận yêu cầu hợp lệ.
- Quy tắc Cookie: Cookie thiết yếu (duy trì giỏ hàng, đăng nhập) được phép chạy mặc định; Cookie quảng cáo/phân tích chỉ chạy khi có Opt-in.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Gắn Cookie Banner chỉ có mỗi nút Đã hiểu hoặc Tôi đồng ý mà không có nút Từ chối hay Tùy chỉnh.
- [!] Vẫn bắn dữ liệu sang Meta Pixel / Google Analytics ngay khi trang vừa tải xong trước khi người dùng bấm nút trên Cookie Banner.
- [!] Xóa tài khoản trên giao diện nhưng không xóa hoặc ẩn danh dữ liệu trong CRM, email marketing hoặc bản sao lưu (backup) theo quy trình.

### Checklist đầu ra bắt buộc
- [ ] Thông báo xử lý dữ liệu cá nhân (Privacy Notice) chuẩn ngôn ngữ dễ hiểu, đầy đủ thành phần luật định.
- [ ] Đặc tả UI/UX Cookie Banner và bộ Checkbox đồng ý tách bạch cho Web/App.
- [ ] Cơ chế kỹ thuật lưu Consent Log và chặn script tracking trước khi Opt-in.
- [ ] Quy trình SOP xử lý yêu cầu xóa/trích xuất/rút lại đồng ý trong SLA 72 giờ.

# CÁCH CHẠY DỰ ÁN - SIÊU ĐỠN GIẢN

## Chạy Toàn Bộ Dự Án (1 Click)

### Cách 1: Double-click
1. Tìm file `start-all.ps1`
2. **Chuột phải** → **Run with PowerShell**

### Cách 2: PowerShell
```powershell
cd "c:\Users\Dell\Desktop\flight_booking_website (1)"
.\start-all.ps1
```

## Nếu Gặp Lỗi "cannot be loaded because running scripts is disabled"

Chạy lệnh này **1 LẦN DUY NHẤT**:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Sau đó chạy lại `start-all.ps1`

## Script Sẽ Tự Động:
- ✅ **Dọn dẹp processes cũ** (kill tất cả Node.js đang chạy)
- ✅ Kiểm tra Node.js, npm
- ✅ Cài đặt dependencies (nếu thiếu)
- ✅ Khởi động Backend (port 3000)
- ✅ Khởi động Frontend (port 4200)
- ✅ Khởi động Admin (port 4201)
- ✅ Hỏi có muốn mở browser không

## Truy Cập:
- Frontend: http://localhost:4200
- Admin: http://localhost:4201
- Backend API: http://localhost:3000

## Dừng Dự Án:
Đóng 3 cửa sổ PowerShell đã mở (Backend, Frontend, Admin)

---

**LƯU Ý:** File `.env` của bạn đã có sẵn nên không cần cấu hình gì thêm!

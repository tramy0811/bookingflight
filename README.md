# 🛫 Flight Booking Website - Hướng Dẫn Chạy Dự Án

## � CHẠY NHANH - CHỈ 3 BƯỚC!

> **Mục tiêu:** Tải về và chạy ngay, không cần cấu hình phức tạp!

### ✅ Bước 1: Cài Đặt Công Cụ Cần Thiết (Chỉ làm 1 lần)

#### 1.1. Node.js (Bắt buộc)
- 📥 Tải về: https://nodejs.org/
- ✅ Chọn phiên bản **LTS** (khuyến nghị: v18 hoặc v20)
- ✅ Cài đặt với tùy chọn mặc định
- ✅ Kiểm tra: Mở PowerShell và gõ `node --version`

#### 1.2. MySQL + DBeaver (Bắt buộc)

**Cài MySQL:**
- 📥 Tải về: https://dev.mysql.com/downloads/mysql/
- ✅ Trong quá trình cài đặt, nhớ **mật khẩu root** (hoặc để trống)
- ✅ Chọn port mặc định: **3306**

**Cài DBeaver (Công cụ quản lý database nhẹ):**
- 📥 Tải về: https://dbeaver.io/download/
- ✅ Chọn **Community Edition** (miễn phí)
- ✅ Cài đặt với tùy chọn mặc định

#### 1.3. Angular CLI (Bắt buộc)
```powershell
npm install -g @angular/cli@18
```

---

### ✅ Bước 2: Setup Database (2 phút)

#### 2.1. Mở DBeaver và kết nối MySQL

1. Mở **DBeaver**
2. Click **Database** → **New Database Connection**
3. Chọn **MySQL** → Click **Next**
4. Điền thông tin:
   - **Host:** localhost
   - **Port:** 3306
   - **Username:** root
   - **Password:** (mật khẩu MySQL của bạn, hoặc để trống)
5. Click **Test Connection** → Nếu thành công → Click **Finish**

#### 2.2. Tạo Database

1. Trong DBeaver, click chuột phải vào kết nối MySQL → **SQL Editor** → **New SQL Script**
2. Mở file `database/init.sql` trong thư mục dự án
3. Copy toàn bộ nội dung và paste vào SQL Editor
4. Click **Execute SQL Statement** (hoặc Ctrl+Enter)
5. ✅ Thấy thông báo "Database flight_booking đã được tạo thành công!"

---

### ✅ Bước 3: Chạy Dự Án (1 click!)

#### 3.1. Cấu hình Backend (Chỉ làm lần đầu)

1. Mở thư mục `flight_booking_be`
2. Tìm file `.env.example`
3. **Copy** file này và đổi tên thành `.env`
4. Mở file `.env` và sửa dòng:
   ```
   DB_PASSWORD=
   ```
   Thành:
   ```
   DB_PASSWORD=your_mysql_password
   ```
   (Thay `your_mysql_password` bằng mật khẩu MySQL của bạn, hoặc để trống nếu không có mật khẩu)

#### 3.2. Chạy Toàn Bộ Dự Án

**Cách 1: Double-click (Đơn giản nhất)**
- Tìm file `start-all.ps1` trong thư mục gốc
- **Double-click** vào file này
- ✅ Xong! Script sẽ tự động làm mọi thứ

**Cách 2: Chạy từ PowerShell**
```powershell
cd "đường_dẫn_đến_thư_mục_dự_án"
.\start-all.ps1
```

> **Lưu ý:** 
> - Script sẽ **tự động dọn dẹp** (kill) tất cả Node.js processes cũ trước khi chạy
> - Nếu gặp lỗi "cannot be loaded because running scripts is disabled", chạy lệnh:
> ```powershell
> Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
> ```

#### 3.3. Truy Cập Ứng Dụng

Sau khi script chạy xong (khoảng 1-2 phút), mở browser và truy cập:

| Ứng Dụng | URL | Mô Tả |
|----------|-----|-------|
| **Frontend User** | http://localhost:4200 | Giao diện đặt vé cho khách hàng |
| **Admin Dashboard** | http://localhost:4201 | Giao diện quản trị |
| **Backend API** | http://localhost:3000 | REST API |
| **API Docs** | http://localhost:3000/api-docs | Tài liệu API (Swagger) |

---

## 📋 Mục Lục Chi Tiết

- [Giới Thiệu](#giới-thiệu)
- [Cấu Trúc Dự Án](#cấu-trúc-dự-án)
- [Chạy Thủ Công (Nâng Cao)](#chạy-thủ-công-nâng-cao)
- [Các Lệnh Hữu Ích](#các-lệnh-hữu-ích)
- [Xử Lý Lỗi Thường Gặp](#xử-lý-lỗi-thường-gặp)

---

## 🎯 Giới Thiệu

Dự án **Flight Booking Website** là một hệ thống đặt vé máy bay hoàn chỉnh bao gồm:
- **Backend API** (Node.js + TypeORM + MySQL)
- **Frontend User** (Angular 18) - Giao diện đặt vé
- **Admin Dashboard** (Angular 18) - Quản lý hệ thống

---

## 📁 Cấu Trúc Dự Án

```
flight_booking_website (1)/
│
├── database/
│   └── init.sql               # ⭐ File SQL khởi tạo database
│
├── flight_booking_be/          # Backend API (Node.js + TypeORM)
│   ├── src/                    # Mã nguồn backend
│   ├── .env.example            # ⭐ Template cấu hình
│   ├── .env                    # Cấu hình thực tế (tự tạo từ .env.example)
│   └── package.json
│
├── flight_booking_fe/          # Frontend User (Angular)
│   ├── src/                    # Mã nguồn frontend
│   └── package.json
│
├── flight_booking_admin_fe/    # Admin Dashboard (Angular)
│   ├── src/                    # Mã nguồn admin
│   └── package.json
│
├── README.md                   # ⭐ File hướng dẫn này
└── start-all.ps1              # ⭐ Script chạy toàn bộ dự án (1 click!)
```

> **⭐ = File quan trọng** cần chú ý khi setup lần đầu

---

## 🔧 Chạy Thủ Công (Nâng Cao)

> **Lưu ý:** Phần này dành cho người dùng muốn chạy từng phần riêng biệt. Nếu bạn muốn chạy nhanh, hãy dùng [script tự động](#-bước-3-chạy-dự-án-1-click) ở trên.

### Cài Đặt Dependencies Thủ Công

```powershell
# Backend
cd flight_booking_be
npm install

# Frontend User
cd ..\flight_booking_fe
npm install

# Admin Dashboard
cd ..\flight_booking_admin_fe
npm install
```

### Chạy Từng Phần Riêng Biệt

**Terminal 1 - Backend:**
```powershell
cd flight_booking_be
npm run dev
```

**Terminal 2 - Frontend User:**
```powershell
cd flight_booking_fe
npm start
```

**Terminal 3 - Admin Dashboard:**
```powershell
cd flight_booking_admin_fe
npm start
```

---

## 📝 Các Lệnh Hữu Ích

### Backend Commands

| Lệnh | Mô Tả |
|------|-------|
| `npm run dev` | Chạy backend ở chế độ development với nodemon |
| `npm run build` | Build backend thành JavaScript |
| `npm start` | Chạy backend từ file đã build |
| `npm test` | Chạy unit tests |

### Frontend Commands

| Lệnh | Mô Tả |
|------|-------|
| `npm start` hoặc `ng serve` | Chạy development server |
| `npm run build` | Build production |
| `npm test` | Chạy unit tests |
| `ng generate component <name>` | Tạo component mới |

---

## 🔍 Kiểm Tra Dự Án Đang Chạy

Sau khi chạy thành công, truy cập các URL sau:

| Service | URL | Mô Tả |
|---------|-----|-------|
| **Backend API** | http://localhost:3000 | REST API |
| **API Docs** | http://localhost:3000/api-docs | Swagger Documentation |
| **Frontend User** | http://localhost:4200 | Giao diện người dùng |
| **Admin Dashboard** | http://localhost:4201 | Giao diện quản trị |

---

## ❗ Xử Lý Lỗi Thường Gặp

### 1. Lỗi Port Đã Được Sử Dụng

**Triệu chứng:**
```
Error: listen EADDRINUSE: address already in use :::3000
```

**Giải pháp:**
```powershell
# Tìm process đang sử dụng port
netstat -ano | findstr :3000

# Kill process (thay <PID> bằng số process ID)
taskkill /PID <PID> /F
```

### 2. Lỗi Kết Nối Database

**Triệu chứng:**
```
Error: connect ECONNREFUSED 127.0.0.1:3306
```

**Giải pháp:**
- Kiểm tra MySQL đã chạy chưa
- Kiểm tra thông tin trong file `.env`
- Đảm bảo database đã được tạo

### 3. Lỗi Angular CLI

**Triệu chứng:**
```
'ng' is not recognized as an internal or external command
```

**Giải pháp:**
```powershell
npm install -g @angular/cli@18
```

### 4. Lỗi Dependencies

**Triệu chứng:**
```
Module not found: Error: Can't resolve '...'
```

**Giải pháp:**
```powershell
# Xóa node_modules và cài lại
rm -r node_modules
rm package-lock.json
npm install
```

### 5. Lỗi CORS

**Triệu chứng:**
```
Access to XMLHttpRequest has been blocked by CORS policy
```

**Giải pháp:**
- Kiểm tra `CORS_ORIGIN` trong file `.env` của backend
- Đảm bảo frontend URL được thêm vào whitelist

---

## 🎓 Tài Liệu Tham Khảo

- [Node.js Documentation](https://nodejs.org/docs/)
- [Angular Documentation](https://angular.io/docs)
- [TypeORM Documentation](https://typeorm.io/)
- [Express.js Documentation](https://expressjs.com/)

---

## 📞 Hỗ Trợ

Nếu gặp vấn đề, vui lòng:
1. Kiểm tra phần [Xử Lý Lỗi Thường Gặp](#xử-lý-lỗi-thường-gặp)
2. Xem logs trong terminal để biết chi tiết lỗi
3. Đảm bảo đã cài đặt đầy đủ dependencies

---

## 📄 License

Copyright © 2026 Flight Booking Website

---

**Chúc bạn code vui vẻ! 🚀✈️**

-- ============================================
-- Flight Booking Database - Initialization
-- ============================================
-- File SQL để khởi tạo database
-- Chạy file này trong DBeaver để tạo database

-- Tạo database nếu chưa tồn tại
CREATE DATABASE IF NOT EXISTS flight_booking
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Sử dụng database
USE flight_booking;

-- Thông báo
SELECT 'Database flight_booking đã được tạo thành công!' AS Message;

-- Hiển thị các bảng (sẽ trống nếu lần đầu chạy)
SHOW TABLES;

-- Lưu ý: TypeORM sẽ tự động tạo các bảng khi bạn chạy backend lần đầu
-- Bạn không cần tạo bảng thủ công

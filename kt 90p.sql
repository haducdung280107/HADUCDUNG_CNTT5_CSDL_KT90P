CREATE DATABASE MANAGER;
-- CÂU 1 DDL
-- 1.1 Tạo bảng categories đúng theo mô tả
USE MANAGER;
CREATE TABLE CATEGORIES (
	CATEGORY_ID INT PRIMARY KEY auto_increment,
    CATEGORY_NAME VARCHAR(100) NOT NULL UNIQUE,
    CATEGORY_DESCRIPTION VARCHAR(255),
    CATEGORY_STATUS BIT DEFAULT 1 NOT NULL
);
-- 1.2 Tạo bảng posts đúng theo mô tả, có ràng buộc khóa ngoại
CREATE TABLE POSTS (
POST_ID INT PRIMARY KEY auto_increment,
POST_TITLE VARCHAR(150) NOT NULL,
POST_CONTENT VARCHAR(255) NOT NULL,
POST_STATUS BIT DEFAULT 1 NOT NULL,
CATEGORY_ID INT,
FOREIGN KEY(CATEGORY_ID) references CATEGORIES(CATEGORY_ID)
);
-- 1.3 Thêm cột created_at vào bảng posts
ALTER TABLE POSTS
ADD CREATED_AT DATETIME;
-- 1.4 Điều chỉnh lại kiểu dữ liệu của post_content để phù hợp với nội dung dài
ALTER TABLE POSTS
MODIFY COLUMN POST_CONTENT TEXT NOT NULL;
-- CÂU 2 INSERT
INSERT INTO CATEGORIES(CATEGORY_NAME,CATEGORY_DESCRIPTION,CATEGORY_STATUS)
VALUES ('C++', 'GIỚI THIỆU NGÔN NHỮ LẬP TRÌNH C',0),
		('HTML', 'GIỚI THIỆU NGÔN NHỮ LẬP TRÌNH HTML',1),
        ('JAVA', 'GIỚI THIỆU NGÔN NHỮ LẬP TRÌNH JAVA',1);
        
INSERT INTO POSTS (POST_TITLE,POST_CONTENT,POST_STATUS,CATEGORY_ID)
VALUES ('VÒNG LẶP','TỎNG QUAN KIẾN THỨC VỀ VÒNG LẶP',1,3),
		('MẢNG','LUYỆN TẬP VỀ MẢNG',0,1),
        ('THUẬT TOÁN SẮP XẾP','HỆ THỐNG KIẾN THỨC VỀ THUẬT TOÁN SẮP XẾP',1,1),
        ('FROM HTML','XÂY DỰNG FROM CỦA HTML',0,2),
        ('FUCNTION','KIỂM TRA KIẾN THỨC FUCNTION',0,3);

-- CÂU 3 SELECT
-- 3.1 Lấy toàn bộ danh sách bài viết (không được dùng select *)
 SELECT 
    POST_ID, 
    POST_TITLE, 
    POST_CONTENT, 
    POST_STATUS, 
    CATEGORY_ID, 
    CREATED_AT 
FROM POSTS;
-- 3.2 Lấy các bài viết có trạng thái = 1
SELECT 
    POST_ID, 
    POST_TITLE, 
    POST_CONTENT, 
    POST_STATUS 
FROM POSTS 
WHERE POST_STATUS = 1;
-- 3.3 Lấy các bài viết theo category_id
SELECT 
	POST_ID, 
    POST_TITLE, 
    POST_CONTENT, 
    POST_STATUS 
FROM POSTS
WHERE CATEGORY_ID=1;
-- 3.4 Lấy danh sách post_title
SELECT POST_TITLE FROM POST;

-- CÂU 4 UPDATE
-- 4.1 Cập nhật tiêu đề của một bài viết theo post_id
UPDATE POSTS
SET POST_TITLE='ARRAY'
WHERE POST_ID = 1;
-- 4.2 Cập nhật trạng thái tất cả bài viết thuộc một category_id
UPDATE POSTS
SET POST_STATUS=1
WHERE CATEGORY_ID=3;

-- CÂU 5 DELETE
-- 5.1 Xóa các bài viết có post_status = 0
DELETE FROM POSTS
WHERE POST_STATUS=0;
-- 5.2 Xóa một category theo category_id và nêu rõ:
-- Có thể xảy ra lỗi gì nếu còn posts liên quan
DELETE FROM POST 
WHERE CATEGORY_ID=3;
/*
Nếu trong bảng POSTS vẫn còn các bài viết thuộc về CATEGORY_ID TA đang định xóa, hệ quản trị
 cơ sở dữ liệu (MySQL) sẽ báo lỗi "Foreign Key Constraint Violation"
*/
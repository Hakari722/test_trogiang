CREATE DATABASE sessions_data;
USE sessions_data;

CREATE TABLE sessions(
	session_id INT PRIMARY KEY AUTO_INCREMENT,
    session_title VARCHAR(150) NOT NULL,
    session_description VARCHAR(255) NOT NULL,
    session_status TINYINT  DEFAULT 0 NOT NULL
    );
    
CREATE TABLE lessons(
	lesson_id INT PRIMARY KEY AUTO_INCREMENT,
    lesson_title VARCHAR(150) NOT NULL,
    lesson_content TEXT NOT NULL,
    lesson_status TINYINT DEFAULT 0 NOT NULL,
    session_id INT,
    FOREIGN KEY (session_id) REFERENCES sessions(session_id)
);

ALTER TABLE lessons 
ADD COLUMN duration TINYINT;

INSERT INTO sessions(session_title, session_description, session_status)
VALUES
('Toán', 'Toán đại cương', 1),
('Lập trình', 'Lập trình cơ bản', 1);

INSERT INTO lessons(lesson_title, lesson_content, lesson_status, session_id, duration)
VALUES

('Giới thiệu Toán','Đây là bài học giới thiệu về toán học cơ bản với nhiều nội dung quan trọng giúp sinh viên nắm nền tảng kiến thức',1, 1, 45),

('Đại số','Nội dung đại số bao gồm phương trình, bất phương trình và các dạng toán phổ biến trong chương trình học hiện nay',1, 1, 60),

('Hình học','Hình học nghiên cứu về điểm, đường, mặt phẳng và các mối quan hệ trong không gian ba chiều...', 0, 1, 50),


('Giới thiệu lập trình','Bài học giúp bạn hiểu lập trình là gì, cách hoạt động của chương trình và tư duy lập trình cơ bản',1, 2, 40),

('Biến và kiểu dữ liệu','Trong lập trình, biến được dùng để lưu trữ dữ liệu và có nhiều kiểu dữ liệu khác nhau như int',1, 2, 55),

('Cấu trúc điều kiện','Cấu trúc điều kiện giúp chương trình đưa ra quyết định dựa trên điều kiện đúng hoặc sai',1, 2, 50);


SELECT lesson_id,lesson_title ,lesson_content , lesson_status,duration
FROM lessons ;

SELECT lesson_id, lesson_title
FROM lessons
WHERE session_id = 1;

SELECT lesson_id, lesson_title
FROM lessons
WHERE lesson_status;

SELECT lesson_title
FROM lessons;

UPDATE lessons
SET lesson_title = 'Toán nâng cao'
WHERE lesson_id = 1;

UPDATE lessons
SET lesson_status = 0
WHERE sessions_id = 1;

DELETE FROM lessons
WHERE lesson_id = 3;

DELETE FROM sessions
WHERE session_id = 1;



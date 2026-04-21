CREATE DATABASE CNTT6_SESSION06 ;
USE CNTT6_SESSION06 ;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO categories (name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- 1 
select 
post.post_id ,
post_title ,

categories_name  AS category_name 
FROM posts p 
INNER JOIN categories 
    ON posts.cat_id = categories.category_id;
    
-- 2 
SELECT 
    posts.post_id,
    posts.title,
    categories.name AS category_name
FROM posts
LEFT JOIN categories 
    ON posts.cat_id = categories.category_id;
    
-- 3 

SELECT 
    categories.name AS category_name,
    posts.title
FROM categories
LEFT JOIN posts 
    ON categories.category_id = posts.cat_id;
    

-- 4 

SELECT *
FROM posts
WHERE cat_id IS NULL;

-- 5 
SELECT categories.*
FROM categories
LEFT JOIN posts 
    ON categories.category_id = posts.cat_id
WHERE posts.post_id IS NULL;


-- 7 
SELECT 
    posts.title,
    categories.name AS category_name
FROM posts
INNER JOIN categories 
    ON posts.cat_id = categories.category_id
WHERE categories.name LIKE '%Công nghệ%';

-- 6 

SELECT 
    categories.name AS category_name,
    COUNT(posts.post_id) AS total_posts
FROM categories
LEFT JOIN posts 
    ON categories.category_id = posts.cat_id
GROUP BY categories.category_id, categories.name;

-- 8 

SELECT 
    categories.name AS category_name,
    posts.title
FROM categories
LEFT JOIN posts 
    ON categories.category_id = posts.cat_id

UNION

SELECT 
    NULL AS category_name,
    posts.title
FROM posts
WHERE posts.cat_id IS NULL;

-- 9 

SELECT 
    categories.name AS category_name,
    COUNT(posts.post_id) AS total_posts
FROM categories
LEFT JOIN posts 
    ON categories.category_id = posts.cat_id
GROUP BY categories.category_id, categories.name
ORDER BY total_posts DESC
LIMIT 1;


-- 10 

SELECT 
    posts.title,
    categories.name AS category_name,
    posts.created_at
FROM posts
LEFT JOIN categories 
    ON posts.cat_id = categories.category_id
ORDER BY 
    categories.name ASC,
    posts.created_at DESC;

    



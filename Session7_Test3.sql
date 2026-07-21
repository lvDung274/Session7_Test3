CREATE TABLE post (
                      post_id SERIAL PRIMARY KEY,
                      user_id INT NOT NULL,
                      content TEXT,
                      tags TEXT[],
                      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                      is_public BOOLEAN DEFAULT TRUE

);

CREATE TABLE post_like
(
    user_id  INT NOT NULL,
    post_id  INT NOT NULL,
    liked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, post_id)
);
--
SELECT * FROM post
WHERE is_public = TRUE AND content ILIKE '%du lich%';

-- Tạo Expression Index
CREATE INDEX idx_post_lower_content ON post (LOWER(content));


-- Tạo GIN Index trên cột tags của bảng post
CREATE INDEX idx_post_tags_gin ON post USING gin (tags);

-- Kiểm tra hiệu suất truy vấn lọc bài đăng theo thẻ 'travel'
EXPLAIN ANALYZE
SELECT * FROM post
WHERE tags @> ARRAY['travel'];

--CREATE INDEX idx_post_recent_public
ON post(created_at DESC)
WHERE is_public = TRUE;

EXPLAIN ANALYZE
SELECT * FROM post
WHERE is_public = TRUE AND created_at >= NOW() - INTERVAL '7 days';
--

CREATE INDEX idx_post_user_recent
    ON post(user_id, created_at DESC);

EXPLAIN ANALYZE
SELECT * FROM post
WHERE user_id = 123
ORDER BY created_at DESC
LIMIT 10;
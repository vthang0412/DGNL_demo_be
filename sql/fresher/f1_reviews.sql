-- F1. Lệnh CREATE TABLE reviews (xem đề). Chỉ tạo bảng reviews, không sửa bảng có sẵn.
-- 4.2.1. Bảng đánh giá phim – tệp sql/fresher/f1_reviews.sql
-- Viết lệnh CREATE TABLE cho bảng reviews lưu đánh giá của khách về phim. Chỉ tạo bảng mới, không sửa bảng có sẵn.
--     Cột	Yêu cầu
--     id	Khoá chính, kiểu BIGINT, tự tăng
--     customer_id	Bắt buộc, tham chiếu khách hàng có thật
--     movie_id	Bắt buộc, tham chiếu phim có thật
--     rating	Bắt buộc, số nguyên từ 1 đến 5
--     content	Không bắt buộc, tối đa 500 ký tự
--     created_at	Bắt buộc; khi chèn không truyền giá trị thì tự lấy thời điểm hiện tại
--
-- •	Mỗi khách chỉ được đánh giá mỗi phim một lần.
-- •	Cơ sở dữ liệu phải tự chặn dữ liệu sai theo các yêu cầu trên; bộ chấm thử chèn dữ liệu đúng và sai vào bảng của bạn.

CREATE TABLE reviews (
                         id BIGINT AUTO_INCREMENT PRIMARY KEY,
                         customer_id BIGINT NOT NULL,
                         movie_id BIGINT NOT NULL,
                         rating INT NOT NULL,
                         content VARCHAR(500),
                         created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                         CONSTRAINT fk_reviews_customer
                             FOREIGN KEY (customer_id)
                                 REFERENCES customers(id),

                         CONSTRAINT fk_reviews_movie
                             FOREIGN KEY (movie_id)
                                 REFERENCES movies(id),

                         CONSTRAINT chk_reviews_rating
                             CHECK (rating BETWEEN 1 AND 5),

                         CONSTRAINT uq_reviews_customer_movie
                             UNIQUE (customer_id, movie_id)
);
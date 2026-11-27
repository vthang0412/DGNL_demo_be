-- I1. Phim thể loại ACTION (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
-- 4.1.1. Phim hành động – tệp sql/intern/i1_phim_hanh_dong.sql
-- •	Liệt kê các phim thể loại ACTION.
-- •	Cột kết quả: title, release_date.
-- •	Sắp xếp: phim khởi chiếu mới nhất trước; cùng ngày khởi chiếu thì theo title tăng dần.
select title, release_date from movies where genre = 'ACTION'
                                       order by release_date desc, title asc;
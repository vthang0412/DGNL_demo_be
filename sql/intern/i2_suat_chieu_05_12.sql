-- I2. Suất chiếu ngày 05/12/2026 còn từ 20 ghế (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
-- 4.1.2. Suất chiếu còn nhiều ghế trong ngày 05/12/2026 – tệp sql/intern/i2_suat_chieu_05_12.sql
-- •	Liệt kê các suất chiếu bắt đầu trong ngày 05/12/2026 (từ 00:00:00 ngày 05/12 đến trước 00:00:00 ngày 06/12) và còn từ 20 ghế trống trở lên.
-- •	Cột kết quả: title (tên phim), room_name (tên phòng), start_time, available_seats.
-- •	Sắp xếp: theo start_time tăng dần; cùng giờ thì theo room_name tăng dần.
select m.title, r.name as room_name, s.start_time, s.available_seats
from showtimes s
join movies m on s.movie_id = m.id
join rooms r on s.room_id = r.id
where s.start_time >= '2026-12-05 00:00:00'
and s.start_time < '2026-12-06 00:00:00'
and s.available_seats >= 20
order by s.start_time asc, r.name asc;
-- I3. Vé đã xác nhận của khách an.nguyen@example.com (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
-- 4.1.3. Vé đã xác nhận của một khách – tệp sql/intern/i3_ve_cua_khach.sql
-- •	Liệt kê các vé CONFIRMED của khách có email an.nguyen@example.com. Lọc theo email, không dùng id của khách.
-- •	Cột kết quả: booking_id, title (tên phim), start_time (giờ chiếu), quantity, total_amount.
-- •	Sắp xếp: theo start_time tăng dần.
select b.id as booking_id, m.title, s.start_time, b.quantity, b.total_amount
from bookings b
join customers c on b.customer_id = c.id
join showtimes s on b.showtime_id = s.id
join movies m on s.movie_id = m.id
where c.email = 'an.nguyen@example.com'
and b.status = 'CONFIRMED'
order by s.start_time asc;
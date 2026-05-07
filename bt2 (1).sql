-- code sau khi đã sửa:

select sum(total_spent)
from(
	select student_id, sum(amount) as total_spent
    from Paymests
    group by student_id
    having total_spent >10000000 -- ban đầu ở đây truyền cả hàm vào, vẫn được tuy nhiên sẽ không được clean code
) as student_VIP;

-- code ban đầu chưa có bí danh ở SELECT đầu, bí danh là thứ bắt buộc phải có
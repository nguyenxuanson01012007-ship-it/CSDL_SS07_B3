select user_id,
       count(*) as total_booking,
       sum(case 
             when status = 'cancelled' then 1 
             else 0 end) as total_cancelled
from booking
group by user_id
having count(*) >= 10
   and sum(case 
			when status = 'cancelled' then 1 
            else 0 end
			) > 5;
            
-- khi group by user_id, mỗi khách sẽ có nhiều dòng đơn hàng
-- case when status = 'cancelled' then 1 else 0 end sẽ kiểm tra từng dòng:
-- nếu là đơn hủy → trả về 1 (được tính)
-- nếu không phải → trả về 0 (bỏ qua)
-- sum() sẽ cộng tất cả các giá trị này trong nhóm → chỉ cộng các số 1 → chính là số đơn bị hủy
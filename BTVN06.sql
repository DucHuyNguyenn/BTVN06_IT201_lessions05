-- trả lời việc sử dụng toán tử or dễ gây hỏng logic vì nếu đươc sử dụng chung với and
-- mà không  có ngoặc thì sự ưu tiên trong đoạn code có chứa and và or có thể gây ra sai logic 
-- AND ưu tiên cao hơn OR
-- Hậu quả:
-- Chỉ cần user_id IS NULL → vẫn được lấy
-- Bỏ qua luôn:
-- khoảng tiền không xét
-- status không xét luôn
-- => Lọt cả đơn 10 triệu, CANCELLED => sai yêu cầu
-- Cách khóa bẫy dùng ngoặc () để nhóm điều kiện OR
-- quy trình chống bẩy đầu vào ở tầng back-end 
-- if(page < 0 || page = 0){
-- page = 1;
-- }
-- const offset = (page - 1) * 20;

-- ta có lệnh hoàn chỉnh như sau 

SELECT 
    id,
    total_amount,
    status,
    note,
    user_id,
    
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level

FROM Orders

WHERE 
    -- Điều kiện 1: khoảng tiền
    total_amount BETWEEN 2000000 AND 5000000
    
    -- Điều kiện 2: không cancelled
    AND status != 'CANCELLED'
    
    -- Điều kiện 3: bộ lọc kép (bắt buộc phải nhóm)
    AND (
        note LIKE '%gấp%'
        OR user_id IS NULL
    )

-- Sắp xếp: đắt nhất lên đầu
ORDER BY total_amount DESC

-- Phân trang
LIMIT 20 OFFSET 40;
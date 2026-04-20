CREATE DATABASE BTVN_SS5;
USE BTVN_SS5;

-- Bãy dữ liệu: 
-- Trả lời: Bộ lọc gần như bị vô hiệu hóa: Vì điểm tín nhiệm (trust_score) thường được thiết kế là số dương (từ 0 đến 100), nên mọi tài xế có trạng thái AVAILABLE đều sẽ thỏa mãn điều kiện >= -10.

-- Viết lại:
SELECT driver_id, name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE' 
	AND trust_score >= 80
ORDER BY 
    distance_km ASC,
    trust_score DESC;
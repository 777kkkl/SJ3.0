-- =====================================================
-- 时间数据迁移脚本 - 报警信息（baojingxinxi）
-- 所有时间增加 489 天，保持处理时间间隔
-- 2024-12-11 → 2026-04-14
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- 更新所有报警记录的时间（增加 489 天）
UPDATE baojingxinxi 
SET baojingshijian = DATE_ADD(baojingshijian, INTERVAL 489 DAY),
    chulishijian = DATE_ADD(chulishijian, INTERVAL 489 DAY)
WHERE id >= 1;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证更新结果
SELECT id, baojingbianhao, baojingshijian, chulishijian 
FROM baojingxinxi 
ORDER BY id;

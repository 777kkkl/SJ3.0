-- =====================================================
-- 时间数据迁移脚本 - 出入记录（churujilu）
-- 时间映射：所有日期增加 489 天
-- 2024-12-07 → 2026-04-10
-- 2024-12-08 → 2026-04-11
-- 2024-12-09 → 2026-04-12
-- 2024-12-10 → 2026-04-13
-- 2024-12-11 → 2026-04-14
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- 更新所有出入记录的时间（增加 489 天）
UPDATE churujilu 
SET jinrushijian = DATE_ADD(jinrushijian, INTERVAL 489 DAY),
    likaishijian = DATE_ADD(likaishijian, INTERVAL 489 DAY)
WHERE id >= 1;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证更新结果
SELECT id, waimaizhanghao, jinrushijian, likaishijian 
FROM churujilu 
ORDER BY id;

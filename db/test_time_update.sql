-- 测试单条记录更新（ID=1）
-- 原时间：2024-12-08 08:30:00
-- 目标时间：2026-04-10 08:30:00（增加 490 天）

SET FOREIGN_KEY_CHECKS = 0;

-- 测试更新一条出入记录
UPDATE churujilu 
SET jinrushijian = DATE_ADD(jinrushijian, INTERVAL 490 DAY),
    likaishijian = DATE_ADD(likaishijian, INTERVAL 490 DAY)
WHERE id = 1;

-- 验证结果
SELECT id, waimaizhanghao, jinrushijian, likaishijian 
FROM churujilu 
WHERE id = 1;

SET FOREIGN_KEY_CHECKS = 1;

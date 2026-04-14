-- =====================================================
-- 时间数据迁移脚本 - 申请记录（shenqingjilu）
-- 按 ID 分布到不同日期，保持原有时间间隔
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ID 1-4: 2026-04-10（原 2024-12-11，提前 4 天）
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 485 DAY)
WHERE id IN (1, 2, 3, 4);

-- ID 5-8: 2026-04-11（原 2024-12-11，提前 3 天）
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 486 DAY)
WHERE id IN (5, 6, 7, 8);

-- ID 9-12: 2026-04-12（原 2024-12-11，提前 2 天）
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 487 DAY)
WHERE id IN (9, 10, 11, 12);

-- ID 13-16: 2026-04-13（原 2024-12-11，提前 1 天）
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 488 DAY)
WHERE id IN (13, 14, 15, 16);

SET FOREIGN_KEY_CHECKS = 1;

-- 验证更新结果
SELECT id, waimaizhanghao, addtime 
FROM shenqingjilu 
ORDER BY id;

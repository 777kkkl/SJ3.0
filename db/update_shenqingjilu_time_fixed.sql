-- =====================================================
-- 时间数据迁移脚本 - 申请记录（shenqingjilu）
-- ID 1-8: 原 2024-12-11 → 2026-04-10 至 2026-04-13
-- ID 9-16: 已经是 2026-04-15，不需要修改
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ID 1-4: 2026-04-10（增加 485 天）
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 485 DAY)
WHERE id IN (1, 2, 3, 4);

-- ID 5-8: 2026-04-11（增加 486 天）
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 486 DAY)
WHERE id IN (5, 6, 7, 8);

-- ID 9-16: 已经是 2026-04-15，保持不变

SET FOREIGN_KEY_CHECKS = 1;

-- 验证更新结果
SELECT id, waimaizhanghao, addtime 
FROM shenqingjilu 
ORDER BY id;

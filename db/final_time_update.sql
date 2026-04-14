-- =====================================================
-- 最终时间迁移脚本 - 2026 年 4 月版
-- 执行前确认：数据已恢复到 backup_before_time_update.sql 状态
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ========================================
-- 1. 更新出入记录（churujilu）
-- 所有记录增加 489 天
-- ========================================
UPDATE churujilu 
SET jinrushijian = DATE_ADD(jinrushijian, INTERVAL 489 DAY),
    likaishijian = DATE_ADD(likaishijian, INTERVAL 489 DAY);

-- ========================================
-- 2. 更新申请记录（shenqingjilu）
-- ID 1-8: 从 2024-12-11 迁移到 2026-04-10/11
-- ID 9-16: 已经是 2026-04-15，保持不变
-- ========================================
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 485 DAY)
WHERE id IN (1, 2, 3, 4);

UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 486 DAY)
WHERE id IN (5, 6, 7, 8);

-- ========================================
-- 3. 更新报警信息（baojingxinxi）
-- 所有记录增加 489 天，从 2024-12-11 到 2026-04-14
-- ========================================
UPDATE baojingxinxi 
SET baojingshijian = DATE_ADD(baojingshijian, INTERVAL 489 DAY),
    chulishijian = DATE_ADD(chulishijian, INTERVAL 489 DAY);

SET FOREIGN_KEY_CHECKS = 1;

-- ========================================
-- 验证结果
-- ========================================
SELECT '=== 出入记录 ===' as info;
SELECT id, waimaizhanghao, jinrushijian, likaishijian FROM churujilu ORDER BY id;

SELECT '=== 申请记录 ===' as info;
SELECT id, waimaizhanghao, addtime FROM shenqingjilu ORDER BY id;

SELECT '=== 报警信息 ===' as info;
SELECT id, baojingbianhao, baojingshijian, chulishijian FROM baojingxinxi ORDER BY id;

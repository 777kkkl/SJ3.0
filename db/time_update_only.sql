-- =====================================================
-- 时间迁移脚本 - 仅更新时间字段
-- 不修改任何中文字段
-- =====================================================

-- 1. 更新出入记录（churujilu）- 增加 489 天
UPDATE churujilu 
SET jinrushijian = DATE_ADD(jinrushijian, INTERVAL 489 DAY),
    likaishijian = DATE_ADD(likaishijian, INTERVAL 489 DAY);

-- 2. 更新申请记录（shenqingjilu）- 只更新 ID 1-8
UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 485 DAY)
WHERE id IN (1, 2, 3, 4);

UPDATE shenqingjilu 
SET addtime = DATE_ADD(addtime, INTERVAL 486 DAY)
WHERE id IN (5, 6, 7, 8);

-- 3. 更新报警信息（baojingxinxi）- 增加 489 天
UPDATE baojingxinxi 
SET baojingshijian = DATE_ADD(baojingshijian, INTERVAL 489 DAY),
    chulishijian = DATE_ADD(chulishijian, INTERVAL 489 DAY);

-- 验证时间结果
SELECT '=== 出入记录 ===' as info;
SELECT id, waimaizhanghao, jinrushijian, likaishijian FROM churujilu ORDER BY id;

SELECT '=== 申请记录 ===' as info;
SELECT id, waimaizhanghao, addtime FROM shenqingjilu ORDER BY id;

SELECT '=== 报警信息 ===' as info;
SELECT id, baojingbianhao, baojingshijian, chulishijian FROM baojingxinxi ORDER BY id;

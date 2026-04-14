-- =====================================================
-- 完整时间迁移脚本
-- 包含：出入记录、申请记录、报警信息
-- 时间映射：增加 489 天（2024-12-07 → 2026-04-10）
-- =====================================================

-- 1. 更新出入记录（churujilu）
UPDATE churujilu 
SET jinrushijian = DATE_ADD(jinrushijian, INTERVAL 489 DAY),
    likaishijian = DATE_ADD(likaishijian, INTERVAL 489 DAY);

-- 2. 更新申请记录（shenqingjilu）
-- ID 1-4: 2026-04-10
UPDATE shenqingjilu SET addtime = DATE_ADD(addtime, INTERVAL 485 DAY) WHERE id IN (1, 2, 3, 4);
-- ID 5-8: 2026-04-11
UPDATE shenqingjilu SET addtime = DATE_ADD(addtime, INTERVAL 486 DAY) WHERE id IN (5, 6, 7, 8);
-- ID 9-16: 已经是 2026-04-15，不需要修改

-- 3. 更新报警信息（baojingxinxi）
UPDATE baojingxinxi 
SET baojingshijian = DATE_ADD(baojingshijian, INTERVAL 489 DAY),
    chulishijian = DATE_ADD(chulishijian, INTERVAL 489 DAY);

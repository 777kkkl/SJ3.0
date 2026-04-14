-- ========================================
-- 全面中文数据验证
-- ========================================

SELECT '=== 1. waimaiyuan（外卖员）===' as table_name;
SELECT id, waimaizhanghao, waimaixingming, peisongpingtai FROM waimaiyuan ORDER BY id LIMIT 8;

SELECT '=== 2. xiaoquguanliyuan（小区管理员）===' as table_name;
SELECT id, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi FROM xiaoquguanliyuan ORDER BY id;

SELECT '=== 3. shenqingjilu（申请记录）===' as table_name;
SELECT id, waimaizhanghao, waimaixingming, guanlizhanghao, guanlixingming, peisongpingtai FROM shenqingjilu ORDER BY id LIMIT 8;

SELECT '=== 4. churujilu（出入记录）===' as table_name;
SELECT id, waimaizhanghao, waimaixingming, guanlizhanghao, guanlixingming, peisongpingtai FROM churujilu ORDER BY id LIMIT 8;

SELECT '=== 5. baojingxinxi（报警信息）===' as table_name;
SELECT id, guanlizhanghao, guanlixingming, baojingleibie, baojingjibie, baojingzhuangtai, chuliren FROM baojingxinxi ORDER BY id;

-- 检查是否有乱码（包含问号的记录）
SELECT '=== 6. 乱码检查 ===' as info;
SELECT 'shenqingjilu 乱码数:' as tbl, COUNT(*) as count FROM shenqingjilu WHERE guanlizhanghao LIKE '%?%' OR waimaixingming LIKE '%?%' OR peisongpingtai LIKE '%?%';
SELECT 'churujilu 乱码数:' as tbl, COUNT(*) as count FROM churujilu WHERE guanlizhanghao LIKE '%?%' OR waimaixingming LIKE '%?%' OR peisongpingtai LIKE '%?%';
SELECT 'baojingxinxi 乱码数:' as tbl, COUNT(*) as count FROM baojingxinxi WHERE guanlizhanghao LIKE '%?%' OR chuliren LIKE '%?%';

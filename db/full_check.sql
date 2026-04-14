-- ========================================
-- 全面中文数据检查 - 所有表所有字段
-- ========================================

-- 1. waimaiyuan（外卖员表）
SELECT '=== 1. waimaiyuan（外卖员表）===' as table_name;
SELECT id, waimaizhanghao, waimaixingming, peisongpingtai FROM waimaiyuan ORDER BY id;

-- 2. xiaoquguanliyuan（小区管理员表）
SELECT '=== 2. xiaoquguanliyuan（小区管理员表）===' as table_name;
SELECT id, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi FROM xiaoquguanliyuan ORDER BY id;

-- 3. shenqingjilu（申请记录表）
SELECT '=== 3. shenqingjilu（申请记录表）===' as table_name;
SELECT id, waimaizhanghao, waimaixingming, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi, peisongpingtai, sfsh, shhf FROM shenqingjilu ORDER BY id;

-- 4. churujilu（出入记录表）
SELECT '=== 4. churujilu（出入记录表）===' as table_name;
SELECT id, waimaizhanghao, waimaixingming, guanlizhanghao, guanlixingming, xiaoqumingcheng, peisongpingtai, jinrushijian, likaishijian, churu zhuangtai FROM churujilu ORDER BY id;

-- 5. baojingxinxi（报警信息表）
SELECT '=== 5. baojingxinxi（报警信息表）===' as table_name;
SELECT id, baojingbianhao, baojingneirong, baojingleibie, baojingjibie, baojingzhuangtai, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi, chuliren, chulijieguo FROM baojingxinxi ORDER BY id;

-- 6. 乱码检查统计
SELECT '=== 6. 乱码检查统计 ===' as info;

SELECT 'waimaiyuan:' as table_name, 
       SUM(CASE WHEN waimaixingming LIKE '%?%' OR peisongpingtai LIKE '%?%' THEN 1 ELSE 0 END) as luanma_count 
FROM waimaiyuan;

SELECT 'xiaoquguanliyuan:' as table_name, 
       SUM(CASE WHEN guanlizhanghao LIKE '%?%' OR guanlixingming LIKE '%?%' OR xiaoqumingcheng LIKE '%?%' OR xiaoqudizhi LIKE '%?%' THEN 1 ELSE 0 END) as luanma_count 
FROM xiaoquguanliyuan;

SELECT 'shenqingjilu:' as table_name, 
       SUM(CASE WHEN waimaixingming LIKE '%?%' OR guanlizhanghao LIKE '%?%' OR guanlixingming LIKE '%?%' OR xiaoqumingcheng LIKE '%?%' OR xiaoqudizhi LIKE '%?%' OR peisongpingtai LIKE '%?%' OR sfsh LIKE '%?%' OR shhf LIKE '%?%' THEN 1 ELSE 0 END) as luanma_count 
FROM shenqingjilu;

SELECT 'churujilu:' as table_name, 
       SUM(CASE WHEN waimaixingming LIKE '%?%' OR guanlizhanghao LIKE '%?%' OR guanlixingming LIKE '%?%' OR xiaoqumingcheng LIKE '%?%' OR peisongpingtai LIKE '%?%' OR churu zhuangtai LIKE '%?%' THEN 1 ELSE 0 END) as luanma_count 
FROM churujilu;

SELECT 'baojingxinxi:' as table_name, 
       SUM(CASE WHEN baojingneirong LIKE '%?%' OR baojingleibie LIKE '%?%' OR baojingjibie LIKE '%?%' OR baojingzhuangtai LIKE '%?%' OR guanlizhanghao LIKE '%?%' OR guanlixingming LIKE '%?%' OR xiaoqumingcheng LIKE '%?%' OR xiaoqudizhi LIKE '%?%' OR chuliren LIKE '%?%' OR chulijieguo LIKE '%?%' THEN 1 ELSE 0 END) as luanma_count 
FROM baojingxinxi;

-- =====================================================
-- 时间迁移验证报告
-- =====================================================

-- 1. 出入记录时间分布
SELECT '出入记录' as 表名，COUNT(*) as 总数，
       DATE_FORMAT(jinrushijian, '%Y-%m-%d') as 日期，
       COUNT(*) as 数量
FROM churujilu
GROUP BY DATE_FORMAT(jinrushijian, '%Y-%m-%d')
ORDER BY 日期;

-- 2. 申请记录时间分布
SELECT '申请记录' as 表名，COUNT(*) as 总数，
       DATE_FORMAT(addtime, '%Y-%m-%d') as 日期，
       COUNT(*) as 数量
FROM shenqingjilu
GROUP BY DATE_FORMAT(addtime, '%Y-%m-%d')
ORDER BY 日期;

-- 3. 报警信息
SELECT '报警信息' as 表名，id, baojingbianhao, 
       DATE_FORMAT(baojingshijian, '%Y-%m-%d %H:%i') as 报警时间，
       DATE_FORMAT(chulishijian, '%Y-%m-%d %H:%i') as 处理时间
FROM baojingxinxi
ORDER BY id;

-- 4. 检查时间逻辑（离开时间应该晚于进入时间）
SELECT '时间逻辑检查' as 检查项，
       COUNT(*) as 异常数量
FROM churujilu
WHERE likaishijian IS NOT NULL AND likaishijian < jinrushijian;

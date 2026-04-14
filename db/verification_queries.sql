-- ============================================
-- 数据验证查询脚本
-- 执行时间：2026-04-14
-- 说明：用于验证修改后的数据是否合理
-- ============================================

-- ============================================
-- 验证 1：检查外卖员年龄是否合理（应该在 18-45 岁之间）
-- ============================================
SELECT 
    id,
    waimaizhanghao,
    waimaixingming,
    nianling,
    CASE 
        WHEN nianling BETWEEN 18 AND 45 THEN '合理'
        ELSE '不合理'
    END as age_status
FROM waimaiyuan
ORDER BY id;

-- ============================================
-- 验证 2：检查出入记录的时间逻辑
-- 离开时间应该晚于进入时间，或者为 NULL（表示还在小区内）
-- ============================================
SELECT 
    id,
    waimaixingming,
    jinrushijian,
    likaishijian,
    churuzhuangtai,
    CASE 
        WHEN churuzhuangtai = '进入' AND likaishijian IS NULL THEN '正常'
        WHEN churuzhuangtai = '离开' AND likaishijian > jinrushijian THEN '正常'
        ELSE '异常'
    END as time_status
FROM churujilu
ORDER BY id;

-- ============================================
-- 验证 3：检查报警信息类型是否多样化
-- ============================================
SELECT 
    id,
    baojingbianhao,
    baojingneirong,
    baojingshijian,
    guanlixingming,
    xiaoqumingcheng
FROM baojingxinxi
ORDER BY id;

-- ============================================
-- 验证 4：检查申请记录审核状态分布
-- ============================================
SELECT 
    sfsh as '审核状态',
    COUNT(*) as 数量,
    shhf as '审核回复示例'
FROM shenqingjilu
GROUP BY sfsh, shhf;

-- 详细查看
SELECT 
    id,
    waimaixingming,
    xiaoqumingcheng,
    sfsh,
    shhf
FROM shenqingjilu
ORDER BY id;

-- ============================================
-- 验证 5：检查视频监控数据完整性
-- ============================================
SELECT 
    id,
    jiankongbianhao,
    shipin,
    CASE 
        WHEN shipin IS NOT NULL AND shipin != '' THEN '有视频'
        ELSE '无视频'
    END as video_status,
    shangchuanshijian
FROM shipinjiankong
ORDER BY id;

-- ============================================
-- 验证 6：检查小区门禁开放时间格式
-- ============================================
SELECT 
    id,
    xiaoqumingcheng,
    kaifangshijian,
    CASE 
        WHEN kaifangshijian REGEXP '^[0-9]{2}:[0-9]{2}-[0-9]{2}:[0-9]{2}$' THEN '格式正确'
        ELSE '格式错误'
    END as format_status
FROM xiaoqumenjin
ORDER BY id;

-- ============================================
-- 验证 7：统计数据概览
-- ============================================
SELECT '外卖员总数' as 表名, COUNT(*) as 记录数 FROM waimaiyuan
UNION ALL
SELECT '小区管理员总数', COUNT(*) FROM xiaoquguanliyuan
UNION ALL
SELECT '出入记录总数', COUNT(*) FROM churujilu
UNION ALL
SELECT '申请记录总数', COUNT(*) FROM shenqingjilu
UNION ALL
SELECT '报警信息总数', COUNT(*) FROM baojingxinxi
UNION ALL
SELECT '视频监控总数', COUNT(*) FROM shipinjiankong
UNION ALL
SELECT '小区门禁总数', COUNT(*) FROM xiaoqumenjin;

-- ============================================
-- 验证 8：检查外键关联完整性
-- ============================================
-- 检查出入记录中的外卖员是否存在
SELECT 
    c.id,
    c.waimaizhanghao,
    CASE 
        WHEN w.id IS NOT NULL THEN '存在'
        ELSE '不存在'
    END as waimaiyuan_status
FROM churujilu c
LEFT JOIN waimaiyuan w ON c.waimaizhanghao = w.waimaizhanghao
ORDER BY c.id;

-- 检查出入记录中的小区管理员是否存在
SELECT 
    c.id,
    c.guanlizhanghao,
    CASE 
        WHEN x.id IS NOT NULL THEN '存在'
        ELSE '不存在'
    END as guanliyuan_status
FROM churujilu c
LEFT JOIN xiaoquguanliyuan x ON c.guanlizhanghao = x.guanlizhanghao
ORDER BY c.id;

-- ============================================
-- 验证 9：检查密码字段（应该已加密）
-- ============================================
SELECT 
    'users' as 表名，
    username as 账号，
    password as 密码，
    CASE 
        WHEN LENGTH(password) > 32 THEN '已加密'
        ELSE '明文或简单密码'
    END as 安全状态
FROM users
UNION ALL
SELECT 
    'xiaoquguanliyuan',
    guanlizhanghao,
    mima,
    CASE 
        WHEN LENGTH(mima) > 32 THEN '已加密'
        ELSE '明文或简单密码'
    END
FROM xiaoquguanliyuan
UNION ALL
SELECT 
    'waimaiyuan',
    waimaizhanghao,
    mima,
    CASE 
        WHEN LENGTH(mima) > 32 THEN '已加密'
        ELSE '明文或简单密码'
    END
FROM waimaiyuan;

-- ============================================
-- 验证 10：查看各表数据分布情况
-- ============================================
-- 出入状态分布
SELECT churuzhuangtai, COUNT(*) as 数量 
FROM churujilu 
GROUP BY churuzhuangtai;

-- 审核状态分布
SELECT sfsh, COUNT(*) as 数量 
FROM shenqingjilu 
GROUP BY sfsh;

-- 配送平台分布
SELECT peisongpingtai, COUNT(*) as 数量 
FROM waimaiyuan 
GROUP BY peisongpingtai;

-- ============================================
-- 执行完毕后，检查所有验证结果
-- 如果发现异常数据，可以及时修正
-- ============================================

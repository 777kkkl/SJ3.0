-- ============================================
-- 数据备份查询脚本
-- 执行时间：2026-04-14
-- 说明：在执行任何修改前，先备份所有重要数据
-- ============================================

-- 1. 备份管理员表数据
SELECT * FROM users;

-- 2. 备份小区管理员表数据
SELECT * FROM xiaoquguanliyuan;

-- 3. 备份外卖员表数据
SELECT * FROM waimaiyuan;

-- 4. 备份小区门禁表数据
SELECT * FROM xiaoqumenjin;

-- 5. 备份出入记录表数据
SELECT * FROM churujilu;

-- 6. 备份申请记录表数据
SELECT * FROM shenqingjilu;

-- 7. 备份报警信息表数据
SELECT * FROM baojingxinxi;

-- 8. 备份视频监控表数据
SELECT * FROM shipinjiankong;

-- 9. 备份配置文件表数据
SELECT * FROM config;

-- ============================================
-- 如需导出为 SQL 文件，可使用以下命令：
-- mysqldump -u root -p123456 springboot79a1788k > backup_20260414.sql
-- ============================================

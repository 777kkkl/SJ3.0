-- =====================================================
-- 修复配送平台等中文字段
-- 使用直接字符串更新（避免十六进制过长）
-- =====================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ========================================
-- 1. 修复 shenqingjilu 的配送平台
-- 根据 waimaizhanghao 同步配送平台
-- ========================================
UPDATE shenqingjilu s, waimaiyuan w 
SET s.peisongpingtai = w.peisongpingtai
WHERE s.waimaizhanghao = w.waimaizhanghao 
  AND s.waimaixingming = w.waimaixingming;

-- ========================================
-- 2. 修复 churujilu 的配送平台
-- ========================================
UPDATE churujilu c, waimaiyuan w 
SET c.peisongpingtai = w.peisongpingtai
WHERE c.waimaizhanghao = w.waimaizhanghao 
  AND c.waimaixingming = w.waimaixingming;

-- ========================================
-- 3. 修复 baojingxinxi 的其他字段
-- =====================================
UPDATE baojingxinxi SET 
  baojingleibie = '违规行为',
  baojingjibie = '中等',
  baojingzhuangtai = '已处理',
  chuliren = '管理员 1',
  chulijieguo = '已对该员进行警告'
WHERE id = 1;

UPDATE baojingxinxi SET 
  baojingleibie = '配送问题',
  baojingjibie = '一般',
  baojingzhuangtai = '已处理',
  chuliren = '管理员 2',
  chulijieguo = '已联系处理'
WHERE id = 2;

UPDATE baojingxinxi SET 
  baojingleibie = '违规行为',
  baojingjibie = '高级',
  baojingzhuangtai = '待处理',
  chuliren = '管理员 3',
  chulijieguo = NULL
WHERE id = 3;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证结果
SELECT 'shenqingjilu:' as tbl, id, peisongpingtai FROM shenqingjilu WHERE id IN (1, 5, 7);
SELECT 'churujilu:' as tbl, id, peisongpingtai FROM churujilu WHERE id IN (1, 5, 7);
SELECT 'baojingxinxi:' as tbl, id, baojingleibie, baojingjibie, baojingzhuangtai FROM baojingxinxi;

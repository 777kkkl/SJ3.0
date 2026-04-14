-- 修复 shenqingjilu 和 churujilu 的 waimaixingming 字段
SET FOREIGN_KEY_CHECKS = 0;

-- 从 waimaiyuan 表同步 waimaixingming
UPDATE shenqingjilu s
INNER JOIN waimaiyuan w ON s.waimaizhanghao = w.waimaizhanghao
SET s.waimaixingming = w.waimaixingming;

UPDATE churujilu c
INNER JOIN waimaiyuan w ON c.waimaizhanghao = w.waimaizhanghao
SET c.waimaixingming = w.waimaixingming;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证
SELECT 'shenqingjilu:' as info, id, waimaizhanghao, waimaixingming FROM shenqingjilu ORDER BY id LIMIT 8;
SELECT 'churujilu:' as info, id, waimaizhanghao, waimaixingming FROM churujilu ORDER BY id LIMIT 8;

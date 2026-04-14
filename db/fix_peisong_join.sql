-- 直接更新所有记录（不管当前值是什么）
UPDATE shenqingjilu s
INNER JOIN waimaiyuan w ON s.waimaizhanghao = w.waimaizhanghao AND s.waimaixingming = w.waimaixingming
SET s.peisongpingtai = w.peisongpingtai;

UPDATE churujilu c
INNER JOIN waimaiyuan w ON c.waimaizhanghao = w.waimaizhanghao AND c.waimaixingming = w.waimaixingming
SET c.peisongpingtai = w.peisongpingtai;

-- 验证
SELECT 'shenqingjilu:' as info, id, waimaizhanghao, peisongpingtai FROM shenqingjilu ORDER BY id LIMIT 8;
SELECT 'churujilu:' as info, id, waimaizhanghao, peisongpingtai FROM churujilu ORDER BY id LIMIT 8;

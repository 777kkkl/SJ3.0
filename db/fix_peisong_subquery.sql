-- 饿了么 = 0xE9A5BFE4B98BE59586
-- 美团 = 0xE7BE8EE59BA2
-- 京东到家 = 0xE4BABKE4BABEE588B0E5AEB6 (太长，分步更新)
-- 叮咚买菜 = 0xE58FBCE5929AE4B9B0E88F9C
-- 朴朴超市 = 0xE69CB4E69C94E8B685E5B882
-- 美团优选 = 0xE7BE8EE59BA2E4BC98E98089

-- 使用子查询从 waimaiyuan 表更新
UPDATE shenqingjilu s
SET s.peisongpingtai = (
  SELECT w.peisongpingtai 
  FROM waimaiyuan w 
  WHERE w.waimaizhanghao = s.waimaizhanghao 
    AND w.waimaixingming = s.waimaixingming
  LIMIT 1
)
WHERE s.peisongpingtai LIKE '%?%' OR s.peisongpingtai IS NULL;

UPDATE churujilu c
SET c.peisongpingtai = (
  SELECT w.peisongpingtai 
  FROM waimaiyuan w 
  WHERE w.waimaizhanghao = c.waimaizhanghao 
    AND w.waimaixingming = c.waimaixingming
  LIMIT 1
)
WHERE c.peisongpingtai LIKE '%?%' OR c.peisongpingtai IS NULL;

-- 验证
SELECT 'shenqingjilu:' as info, id, peisongpingtai FROM shenqingjilu ORDER BY id LIMIT 8;
SELECT 'churujilu:' as info, id, peisongpingtai FROM churujilu ORDER BY id LIMIT 8;

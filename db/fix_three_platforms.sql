SET FOREIGN_KEY_CHECKS = 0;

-- 修复 wm005 - 京东到家
UPDATE shenqingjilu SET peisongpingtai = 0xE4BAACE4B89CE588B0E5AEB6 WHERE waimaizhanghao = 'wm005';
UPDATE churujilu SET peisongpingtai = 0xE4BAACE4B89CE588B0E5AEB6 WHERE waimaizhanghao = 'wm005';

-- 修复 wm006 - 叮咚买菜
UPDATE shenqingjilu SET peisongpingtai = 0xE58FAEE5929AE4B9B0E88F9C WHERE waimaizhanghao = 'wm006';
UPDATE churujilu SET peisongpingtai = 0xE58FAEE5929AE4B9B0E88F9C WHERE waimaizhanghao = 'wm006';

-- 修复 wm007 - 朴朴超市
UPDATE shenqingjilu SET peisongpingtai = 0xE69CB4E69CB4E8B685E5B882 WHERE waimaizhanghao = 'wm007';
UPDATE churujilu SET peisongpingtai = 0xE69CB4E69CB4E8B685E5B882 WHERE waimaizhanghao = 'wm007';

SET FOREIGN_KEY_CHECKS = 1;

-- 验证
SELECT 'shenqingjilu:' as info, id, waimaizhanghao, peisongpingtai FROM shenqingjilu WHERE id IN (5, 6, 7);
SELECT 'churujilu:' as info, id, waimaizhanghao, peisongpingtai FROM churujilu WHERE id IN (5, 6, 7);

-- 禁用外键检查
SET FOREIGN_KEY_CHECKS = 0;

-- 更新 shenqingjilu 的配送平台
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4BA86E4B988 WHERE waimaizhanghao = 'wm001';
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE waimaizhanghao = 'wm002';
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4BA86E4B988 WHERE waimaizhanghao = 'wm003';
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE waimaizhanghao = 'wm004';
UPDATE shenqingjilu SET peisongpingtai = 0xE4BABEE588B0E5AEB6 WHERE waimaizhanghao = 'wm005';
UPDATE shenqingjilu SET peisongpingtai = 0xE58FBCE5929AE4B9B0E88F9C WHERE waimaizhanghao = 'wm006';
UPDATE shenqingjilu SET peisongpingtai = 0xE69CB4E69C94E8B685E5B882 WHERE waimaizhanghao = 'wm007';
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2E4BC98E98089 WHERE waimaizhanghao = 'wm008';

-- 更新 churujilu 的配送平台
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4BA86E4B988 WHERE waimaizhanghao = 'wm001';
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE waimaizhanghao = 'wm002';
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4BA86E4B988 WHERE waimaizhanghao = 'wm003';
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE waimaizhanghao = 'wm004';
UPDATE churujilu SET peisongpingtai = 0xE4BABEE588B0E5AEB6 WHERE waimaizhanghao = 'wm005';
UPDATE churujilu SET peisongpingtai = 0xE58FBCE5929AE4B9B0E88F9C WHERE waimaizhanghao = 'wm006';
UPDATE churujilu SET peisongpingtai = 0xE69CB4E69C94E8B685E5B882 WHERE waimaizhanghao = 'wm007';
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2E4BC98E98089 WHERE waimaizhanghao = 'wm008';

-- 重新启用外键检查
SET FOREIGN_KEY_CHECKS = 1;

-- 验证
SELECT 'shenqingjilu:' as info, id, waimaizhanghao, peisongpingtai FROM shenqingjilu ORDER BY id LIMIT 8;
SELECT 'churujilu:' as info, id, waimaizhanghao, peisongpingtai FROM churujilu ORDER BY id LIMIT 8;

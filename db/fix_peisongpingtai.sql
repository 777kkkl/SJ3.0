-- =====================================================
-- 修复 shenqingjilu 和 churujilu 的配送平台字段
-- 从 waimaiyuan 表同步正确的配送平台
-- =====================================================

-- 修复 shenqingjilu
UPDATE shenqingjilu SET peisongpingtai = '饿了么' WHERE waimaizhanghao = 'wm001';
UPDATE shenqingjilu SET peisongpingtai = '美团' WHERE waimaizhanghao = 'wm002';
UPDATE shenqingjilu SET peisongpingtai = '饿了么' WHERE waimaizhanghao = 'wm003';
UPDATE shenqingjilu SET peisongpingtai = '美团' WHERE waimaizhanghao = 'wm004';
UPDATE shenqingjilu SET peisongpingtai = '京东到家' WHERE waimaizhanghao = 'wm005';
UPDATE shenqingjilu SET peisongpingtai = '叮咚买菜' WHERE waimaizhanghao = 'wm006';
UPDATE shenqingjilu SET peisongpingtai = '朴朴超市' WHERE waimaizhanghao = 'wm007';
UPDATE shenqingjilu SET peisongpingtai = '美团优选' WHERE waimaizhanghao = 'wm008';

-- 修复 churujilu
UPDATE churujilu SET peisongpingtai = '饿了么' WHERE waimaizhanghao = 'wm001';
UPDATE churujilu SET peisongpingtai = '美团' WHERE waimaizhanghao = 'wm002';
UPDATE churujilu SET peisongpingtai = '饿了么' WHERE waimaizhanghao = 'wm003';
UPDATE churujilu SET peisongpingtai = '美团' WHERE waimaizhanghao = 'wm004';
UPDATE churujilu SET peisongpingtai = '京东到家' WHERE waimaizhanghao = 'wm005';
UPDATE churujilu SET peisongpingtai = '叮咚买菜' WHERE waimaizhanghao = 'wm006';
UPDATE churujilu SET peisongpingtai = '朴朴超市' WHERE waimaizhanghao = 'wm007';
UPDATE churujilu SET peisongpingtai = '美团优选' WHERE waimaizhanghao = 'wm008';

-- 验证
SELECT 'shenqingjilu:' as tbl, id, waimaizhanghao, peisongpingtai FROM shenqingjilu ORDER BY id LIMIT 8;
SELECT 'churujilu:' as tbl, id, waimaizhanghao, peisongpingtai FROM churujilu ORDER BY id LIMIT 8;

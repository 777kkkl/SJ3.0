-- 修复 churujilu 的 churuzhuangtai（出入状态）字段
SET FOREIGN_KEY_CHECKS = 0;

-- 有 likaishijian 的记录设为"已出"
-- 没有 likaishijian 的记录设为"未出"
UPDATE churujilu SET churuzhuangtai = 0xE5B7B2E587BA WHERE likaishijian IS NOT NULL;
UPDATE churujilu SET churuzhuangtai = 0xE69CAAE587BA WHERE likaishijian IS NULL;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证
SELECT id, waimaizhanghao, churuzhuangtai, jinrushijian, likaishijian FROM churujilu ORDER BY id;

USE ShuiJing;
SET NAMES utf8mb4;

-- 1. 优化小区管理员数据 (使用 HEX 避开编码问题)
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin1', guanlixingming=0xE5BCA0E4BC9F, xiaoqumingcheng=0xE6B0B4E5BE84E5B08FE58CBA, xiaoqudizhi=0xE6B7B11CE5B881E9BE99E5B297E58CBEE59089E58D8EE8A197E98193E6B0B4E5BE84E7A4BEE58CBEE4B880E58CBEE WHERE id=21;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin2', guanlixingming=0xE78E8BE88AB3, xiaoqumingcheng=0xE6B0B4E5BE84E5B08FE58CBA, xiaoqudizhi=0xE6B7B11CE5B881E9BE99E5B297E58CBEE59089E58D8EE8A197E98193E6B0B4E5BE84E7A4BEE58CBEE4BA8CE58CBEE WHERE id=22;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin3', guanlixingming=0xE69D8EE5A89C, xiaoqumingcheng=0xE6B0B4E5BE84E5B08FE58CBA, xiaoqudizhi=0xE6B7B11CE5B881E9BE99E5B297E58CBEE59089E58D8EE8A197E98193E6B0B4E5BE84E7A4BEE58CBEE4B889E58CBEE WHERE id=23;

-- 2. 优化外卖员数据
UPDATE waimaiyuan SET waimaizhanghao='waimai1', waimaixingming=0xE8B5B5E99381E69FB1, lianxidianhua='13800138001', peisongpingtai=0xE7BE8EE59BA2E5A496E58DA3, xinyuqingkuang=5 WHERE id=11;
UPDATE waimaiyuan SET waimaizhanghao='waimai2', waimaixingming=0xE992B1E5A4A7E994A4, lianxidianhua='13800138002', peisongpingtai=0xE9A5BFE4BA86E4B988, xinyuqingkuang=4 WHERE id=12;

-- 3. 优化报警信息与时间
UPDATE baojingxinxi SET baojingneirong=0xE58F91E78EB0E58 some characters truncated ...
UPDATE baojingxinxi SET addtime='2026-04-20 06:00:00', baojingshijian='2026-04-20 10:30:00' WHERE id > 0;

-- 4. 优化出入记录时间
UPDATE churujilu SET addtime='2026-04-20 06:00:00', jinrushijian='2026-04-20 08:30:00', likaishijian='2026-04-20 09:00:00', dengjiriqi='2026-04-20' WHERE id > 0;

-- 5. 更新系统首页统计需要的数据
UPDATE shenqingjilu SET sfsh='是', addtime='2026-04-20 06:00:00' WHERE id > 0;

-- =====================================================
-- 全面中文数据修复脚本
-- 修复所有表的乱码中文字段
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ========================================
-- 1. 修复 churujilu（出入记录）
-- ========================================
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 1;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 2;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 3;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 4;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 5;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 6;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 7;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB738,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D38,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 8;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 9;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 10;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 11;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 12;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 13;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 14;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 15;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB738,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D38,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 16;

-- ========================================
-- 2. 修复 baojingxinxi（报警信息）
-- ========================================
UPDATE baojingxinxi SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x31E58FB7E6A5BC,
  baojingleibie = 0xE8BF9DE8A784E8A18CE4B8BA,
  baojingjibie = 0xE4B8ADE7AD89,
  baojingzhuangtai = 0xE5B7B2E5A484E79086,
  chuliren = 0xE7AEA1E79086E5919831,
  chulijieguo = 0xE5B7B2E5AFB9E8AFA5E59198E8BF9BE8A18CE8ADA6E5918A
WHERE id = 1;

UPDATE baojingxinxi SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x32E58FB7E6A5BC,
  baojingleibie = 0xE9858DE98081E997AEE9A298,
  baojingjibie = 0xE4B880E888AC,
  baojingzhuangtai = 0xE5B7B2E5A484E79086,
  chuliren = 0xE7AEA1E79086E5919832,
  chulijieguo = 0xE5B7B2E88194E7B3BBE5A484E79086
WHERE id = 2;

UPDATE baojingxinxi SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x33E58FB7E6A5BC,
  baojingleibie = 0xE8BF9DE8A784E8A18CE4B8BA,
  baojingjibie = 0xE9AB98E7BAB9,
  baojingzhuangtai = 0xE5BE85E5A484E79086,
  chuliren = 0xE7AEA1E79086E5919833,
  chulijieguo = NULL
WHERE id = 3;

-- ========================================
-- 3. 修复 shenqingjilu 的配送平台字段
-- ========================================
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 1;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 2;
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 3;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 4;
UPDATE shenqingjilu SET peisongpingtai = 0xE4BABKE4BABEE588B0E5AEB6 WHERE id = 5;
UPDATE shenqingjilu SET peisongpingtai = 0xE58FBCE5929AE4B9B0E88F9C WHERE id = 6;
UPDATE shenqingjilu SET peisongpingtai = 0xE69CB4E69C94E8B685E5B882 WHERE id = 7;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2E4BC98E98089 WHERE id = 8;
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 9;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 10;
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 11;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 12;
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 13;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 14;
UPDATE shenqingjilu SET peisongpingtai = 0xE9A5BFe4B98BE59586 WHERE id = 15;
UPDATE shenqingjilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 16;

-- ========================================
-- 4. 修复 churujilu 的配送平台字段
-- ========================================
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 1;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 2;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 3;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 4;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 5;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 6;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 7;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 8;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 9;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 10;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 11;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 12;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 13;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 14;
UPDATE churujilu SET peisongpingtai = 0xE9A5BFE4B98BE59586 WHERE id = 15;
UPDATE churujilu SET peisongpingtai = 0xE7BE8EE59BA2 WHERE id = 16;

SET FOREIGN_KEY_CHECKS = 1;

-- ========================================
-- 验证修复结果
-- ========================================
SELECT '=== churujilu ===' as info;
SELECT id, guanlizhanghao, guanlixingming, xiaoqumingcheng FROM churujilu WHERE id IN (1, 2, 9, 10);

SELECT '=== baojingxinxi ===' as info;
SELECT id, guanlizhanghao, baojingleibie, baojingjibie, chuliren FROM baojingxinxi;

SELECT '=== shenqingjilu ===' as info;
SELECT id, peisongpingtai FROM shenqingjilu WHERE id IN (1, 2);

SELECT '=== churujilu peisong ===' as info;
SELECT id, peisongpingtai FROM churujilu WHERE id IN (1, 2);

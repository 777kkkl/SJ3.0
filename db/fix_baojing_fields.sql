-- =====================================================
-- 修复 baojingxinxi 的其他中文字段
-- 使用十六进制
-- =====================================================

UPDATE baojingxinxi SET 
  baojingleibie = 0xE8BF9DE8A784E8A18CE4B8BA,
  baojingjibie = 0xE4B8ADE7AD89,
  baojingzhuangtai = 0xE5B7B2E5A484E79086,
  chuliren = 0xE7AEA1E79086E5919831,
  chulijieguo = 0xE5B7B2E5AFB9E8AFA5E59198E8BF9BE8A18CE8ADA6E5918A
WHERE id = 1;

UPDATE baojingxinxi SET 
  baojingleibie = 0xE9858DE98081E997AEE9A298,
  baojingjibie = 0xE4B880E888AC,
  baojingzhuangtai = 0xE5B7B2E5A484E79086,
  chuliren = 0xE7AEA1E79086E5919832,
  chulijieguo = 0xE5B7B2E88194E7B3BBE5A484E79086
WHERE id = 2;

UPDATE baojingxinxi SET 
  baojingleibie = 0xE8BF9DE8A784E8A18CE4B8BA,
  baojingjibie = 0xE9AB98E7BAB9,
  baojingzhuangtai = 0xE5BE85E5A484E79086,
  chuliren = 0xE7AEA1E79086E5919833,
  chulijieguo = NULL
WHERE id = 3;

-- 验证
SELECT id, baojingleibie, baojingjibie, baojingzhuangtai, chuliren FROM baojingxinxi;

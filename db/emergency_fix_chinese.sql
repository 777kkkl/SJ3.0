-- =====================================================
-- 紧急修复：恢复所有管理字段的中文数据
-- 使用十六进制值避免编码问题
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- 修复 shenqingjilu 表（申请记录）
-- ID 1-8
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x31E58FB7E6A5BC
WHERE id = 1;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x32E58FB7E6A5BC
WHERE id = 2;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x33E58FB7E6A5BC
WHERE id = 3;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x34E58FB7E6A5BC
WHERE id = 4;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x35E58FB7E6A5BC
WHERE id = 5;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x36E58FB7E6A5BC
WHERE id = 6;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x37E58FB7E6A5BC
WHERE id = 7;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB738,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D38,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x38E58FB7E6A5BC
WHERE id = 8;

-- ID 9-16
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x31E58FB7E6A5BC
WHERE id = 9;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x32E58FB7E6A5BC
WHERE id = 10;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x35E58FB7E6A5BC
WHERE id = 11;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x36E58FB7E6A5BC
WHERE id = 12;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x33E58FB7E6A5BC
WHERE id = 13;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x37E58FB7E6A5BC
WHERE id = 14;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x34E58FB7E6A5BC
WHERE id = 15;

UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB738,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D38,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x38E58FB7E6A5BC
WHERE id = 16;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证结果
SELECT id, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi 
FROM shenqingjilu 
ORDER BY id;

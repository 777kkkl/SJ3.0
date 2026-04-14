-- =====================================================
-- 修复所有表的中文管理字段
-- =====================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ========================================
-- 1. 修复 churujilu（出入记录）管理字段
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
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 10;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 11;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 12;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 13;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 14;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 15;

UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB738,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D38,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 16;

-- ========================================
-- 2. 修复 baojingxinxi（报警信息）管理字段
-- ========================================
UPDATE baojingxinxi SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x31E58FB7E6A5BC
WHERE id = 1;

UPDATE baojingxinxi SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x32E58FB7E6A5BC
WHERE id = 2;

UPDATE baojingxinxi SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x33E58FB7E6A5BC
WHERE id = 3;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证
SELECT 'churujilu:' as tbl, id, guanlizhanghao, guanlixingming FROM churujilu WHERE id IN (1, 2, 9);
SELECT 'baojingxinxi:' as tbl, id, guanlizhanghao, guanlixingming FROM baojingxinxi;

-- 使用十六进制值避免编码问题
SET FOREIGN_KEY_CHECKS = 0;

-- ID 9: 管理账号 1, 管理姓名 1, 水径小区，1 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x31E58FB7E6A5BC
WHERE id = 9;

-- ID 10: 管理账号 2, 管理姓名 2, 水径小区，2 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x32E58FB7E6A5BC
WHERE id = 10;

-- ID 11: 管理账号 5, 管理姓名 5, 水径小区，5 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x35E58FB7E6A5BC
WHERE id = 11;

-- ID 12: 管理账号 6, 管理姓名 6, 水径小区，6 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x36E58FB7E6A5BC
WHERE id = 12;

-- ID 13: 管理账号 3, 管理姓名 3, 水径小区，3 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x33E58FB7E6A5BC
WHERE id = 13;

-- ID 14: 管理账号 7, 管理姓名 7, 水径小区，7 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x37E58FB7E6A5BC
WHERE id = 14;

-- ID 15: 管理账号 4, 管理姓名 4, 水径小区，4 号楼
UPDATE shenqingjilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA,
  xiaoqudizhi = 0x34E58FB7E6A5BC
WHERE id = 15;

-- ID 16: 管理账号 8, 管理姓名 8, 水径小区，8 号楼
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
WHERE id >= 9
ORDER BY id;

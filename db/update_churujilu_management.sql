-- 更新出入记录的管理字段 (ID 9-16)
SET FOREIGN_KEY_CHECKS = 0;

-- ID 9: 管理账号 1, 管理姓名 1, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB731,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D31,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 9;

-- ID 10: 管理账号 5, 管理姓名 5, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB735,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D35,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 10;

-- ID 11: 管理账号 2, 管理姓名 2, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB732,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D32,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 11;

-- ID 12: 管理账号 6, 管理姓名 6, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB736,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D36,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 12;

-- ID 13: 管理账号 3, 管理姓名 3, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB733,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D33,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 13;

-- ID 14: 管理账号 7, 管理姓名 7, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB737,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D37,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 14;

-- ID 15: 管理账号 4, 管理姓名 4, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB734,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D34,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 15;

-- ID 16: 管理账号 8, 管理姓名 8, 水径小区
UPDATE churujilu SET 
  guanlizhanghao = 0xE7AEA1E79086E8B4A6E58FB738,
  guanlixingming = 0xE7AEA1E79086E5A793E5908D38,
  xiaoqumingcheng = 0xE6B0B4E5BE84E5B08FE58CBA
WHERE id = 16;

SET FOREIGN_KEY_CHECKS = 1;

-- 验证结果
SELECT id, waimaizhanghao, waimaixingming, guanlizhanghao, guanlixingming, xiaoqumingcheng 
FROM churujilu 
WHERE id >= 9
ORDER BY id;

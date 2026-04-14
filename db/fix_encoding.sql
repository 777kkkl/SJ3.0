-- 设置正确的字符编码
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- 临时禁用外键检查
SET FOREIGN_KEY_CHECKS = 0;

-- 更新申请记录的管理字段（ID 9-16）
UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 1', 
  guanlixingming = '管理姓名 1', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '1 号楼' 
WHERE id = 9;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 2', 
  guanlixingming = '管理姓名 2', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '2 号楼' 
WHERE id = 10;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 5', 
  guanlixingming = '管理姓名 5', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '5 号楼' 
WHERE id = 11;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 6', 
  guanlixingming = '管理姓名 6', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '6 号楼' 
WHERE id = 12;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 3', 
  guanlixingming = '管理姓名 3', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '3 号楼' 
WHERE id = 13;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 7', 
  guanlixingming = '管理姓名 7', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '7 号楼' 
WHERE id = 14;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 4', 
  guanlixingming = '管理姓名 4', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '4 号楼' 
WHERE id = 15;

UPDATE shenqingjilu SET 
  guanlizhanghao = '管理账号 8', 
  guanlixingming = '管理姓名 8', 
  xiaoqumingcheng = '水径小区', 
  xiaoqudizhi = '8 号楼' 
WHERE id = 16;

-- 重新启用外键检查
SET FOREIGN_KEY_CHECKS = 1;

-- 验证更新结果
SELECT id, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi 
FROM shenqingjilu 
WHERE id >= 9
ORDER BY id;

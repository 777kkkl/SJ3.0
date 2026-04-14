-- ============================================
-- 数据库修复脚本
-- 执行时间：2026-04-14
-- 说明：逐步修复数据问题，每一步都可单独回滚
-- ============================================

-- 开始事务（如果执行失败可以回滚）
START TRANSACTION;

-- ============================================
-- 第 1 步：修复外卖员年龄数据（1-8 岁 -> 18-45 岁）
-- ============================================
UPDATE waimaiyuan SET nianling = 25 WHERE id = 11;
UPDATE waimaiyuan SET nianling = 28 WHERE id = 12;
UPDATE waimaiyuan SET nianling = 22 WHERE id = 13;
UPDATE waimaiyuan SET nianling = 30 WHERE id = 14;
UPDATE waimaiyuan SET nianling = 26 WHERE id = 15;
UPDATE waimaiyuan SET nianling = 35 WHERE id = 16;
UPDATE waimaiyuan SET nianling = 29 WHERE id = 17;
UPDATE waimaiyuan SET nianling = 32 WHERE id = 18;

-- ============================================
-- 第 2 步：修复出入记录的时间逻辑问题
-- 离开时间应该晚于进入时间至少 30 分钟
-- ============================================
UPDATE churujilu SET 
    jinrushijian = '2024-12-11 08:30:00',
    likaishijian = '2024-12-11 09:15:00',
    churuzhuangtai = '离开'
WHERE id = 1;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 10:00:00',
    likaishijian = '2024-12-11 10:45:00',
    churuzhuangtai = '离开'
WHERE id = 2;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 11:20:00',
    likaishijian = '2024-12-11 12:05:00',
    churuzhuangtai = '离开'
WHERE id = 3;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 13:00:00',
    likaishijian = '2024-12-11 13:30:00',
    churuzhuangtai = '离开'
WHERE id = 4;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 14:15:00',
    likaishijian = '2024-12-11 14:50:00',
    churuzhuangtai = '离开'
WHERE id = 5;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 15:30:00',
    likaishijian = NULL,
    churuzhuangtai = '进入'
WHERE id = 6;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 16:00:00',
    likaishijian = NULL,
    churuzhuangtai = '进入'
WHERE id = 7;

UPDATE churujilu SET 
    jinrushijian = '2024-12-11 16:30:00',
    likaishijian = '2024-12-11 17:00:00',
    churuzhuangtai = '离开'
WHERE id = 8;

-- ============================================
-- 第 3 步：丰富报警信息类型
-- ============================================
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211001', baojingneirong = '可疑人员徘徊', baojingshijian = '2024-12-11 02:30:00' WHERE id = 1;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211002', baojingneirong = '消防通道堵塞', baojingshijian = '2024-12-11 09:15:00' WHERE id = 2;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211003', baojingneirong = '电梯故障', baojingshijian = '2024-12-11 11:45:00' WHERE id = 3;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211004', baojingneirong = '噪音投诉', baojingshijian = '2024-12-11 14:20:00' WHERE id = 4;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211005', baojingneirong = '门禁异常', baojingshijian = '2024-12-11 16:00:00' WHERE id = 5;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211006', baojingneirong = '车辆违停', baojingshijian = '2024-12-11 18:30:00' WHERE id = 6;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211007', baojingneirong = '宠物扰民', baojingshijian = '2024-12-11 20:00:00' WHERE id = 7;
UPDATE baojingxinxi SET baojingbianhao = 'BJ20241211008', baojingneirong = '水管漏水', baojingshijian = '2024-12-11 22:15:00' WHERE id = 8;

-- ============================================
-- 第 4 步：丰富申请记录审核状态
-- ============================================
UPDATE shenqingjilu SET sfsh = '是', shhf = '审核通过，允许进入' WHERE id = 1;
UPDATE shenqingjilu SET sfsh = '是', shhf = '审核通过，允许进入' WHERE id = 2;
UPDATE shenqingjilu SET sfsh = '是', shhf = '审核通过，允许进入' WHERE id = 3;
UPDATE shenqingjilu SET sfsh = '否', shhf = '审核不通过：照片不清晰' WHERE id = 4;
UPDATE shenqingjilu SET sfsh = '待审核', shhf = '' WHERE id = 5;
UPDATE shenqingjilu SET sfsh = '待审核', shhf = '' WHERE id = 6;
UPDATE shenqingjilu SET sfsh = '是', shhf = '审核通过，允许进入' WHERE id = 7;
UPDATE shenqingjilu SET sfsh = '否', shhf = '审核不通过：信誉分过低' WHERE id = 8;

-- ============================================
-- 第 5 步：修复视频监控表数据
-- ============================================
UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211001',
    shipin = 'upload/video/jiankong_001.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 1;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211002',
    shipin = 'upload/video/jiankong_002.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 2;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211003',
    shipin = 'upload/video/jiankong_003.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 3;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211004',
    shipin = 'upload/video/jiankong_004.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 4;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211005',
    shipin = 'upload/video/jiankong_005.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 5;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211006',
    shipin = 'upload/video/jiankong_006.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 6;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211007',
    shipin = 'upload/video/jiankong_007.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 7;

UPDATE shipinjiankong SET 
    jiankongbianhao = 'JK20241211008',
    shipin = 'upload/video/jiankong_008.mp4',
    shangchuanshijian = '2024-12-11'
WHERE id = 8;

-- ============================================
-- 第 6 步：规范化小区门禁开放时间格式
-- ============================================
UPDATE xiaoqumenjin SET kaifangshijian = '06:00-22:00' WHERE id = 1;
UPDATE xiaoqumenjin SET kaifangshijian = '06:00-22:00' WHERE id = 2;
UPDATE xiaoqumenjin SET kaifangshijian = '00:00-24:00' WHERE id = 3;
UPDATE xiaoqumenjin SET kaifangshijian = '06:00-22:00' WHERE id = 4;
UPDATE xiaoqumenjin SET kaifangshijian = '06:00-22:00' WHERE id = 5;
UPDATE xiaoqumenjin SET kaifangshijian = '00:00-24:00' WHERE id = 6;
UPDATE xiaoqumenjin SET kaifangshijian = '06:00-22:00' WHERE id = 7;
UPDATE xiaoqumenjin SET kaifangshijian = '06:00-22:00' WHERE id = 8;

-- ============================================
-- 第 7 步：更新 config 表的图片路径
-- ============================================
UPDATE config SET value = 'upload/image/picture1.jpg' WHERE id = 1;
UPDATE config SET value = 'upload/image/picture2.jpg' WHERE id = 2;
UPDATE config SET value = 'upload/image/picture3.jpg' WHERE id = 3;

-- 提交事务
COMMIT;

-- ============================================
-- 如果执行过程中出现问题，可以使用以下命令回滚：
-- ROLLBACK;
-- ============================================

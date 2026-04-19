USE ShuiJing;

-- 1. 优化小区管理员数据
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin1', guanlixingming='张伟', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区一区' WHERE id=21;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin2', guanlixingming='王芳', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区二区' WHERE id=22;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin3', guanlixingming='李娜', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区三区' WHERE id=23;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin4', guanlixingming='刘强', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区四区' WHERE id=24;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin5', guanlixingming='陈杰', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区五区' WHERE id=25;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin6', guanlixingming='杨洋', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区六区' WHERE id=26;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin7', guanlixingming='黄勇', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区七区' WHERE id=27;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin8', guanlixingming='周静', xiaoqumingcheng='水径小区', xiaoqudizhi='深圳市龙岗区吉华街道水径社区八区' WHERE id=28;

-- 2. 优化外卖员数据
UPDATE waimaiyuan SET waimaizhanghao='waimai1', waimaixingming='赵铁柱', lianxidianhua='13800138001', peisongpingtai='美团外卖', xinyuqingkuang=5 WHERE id=11;
UPDATE waimaiyuan SET waimaizhanghao='waimai2', waimaixingming='钱大锤', lianxidianhua='13800138002', peisongpingtai='饿了么', xinyuqingkuang=4 WHERE id=12;
UPDATE waimaiyuan SET waimaizhanghao='waimai3', waimaixingming='孙木头', lianxidianhua='13800138003', peisongpingtai='美团外卖', xinyuqingkuang=5 WHERE id=13;
UPDATE waimaiyuan SET waimaizhanghao='waimai4', waimaixingming='李二狗', lianxidianhua='13800138004', peisongpingtai='闪送', xinyuqingkuang=3 WHERE id=14;
UPDATE waimaiyuan SET waimaizhanghao='waimai5', waimaixingming='周小龙', lianxidianhua='13800138005', peisongpingtai='顺丰同城', xinyuqingkuang=5 WHERE id=15;
UPDATE waimaiyuan SET waimaizhanghao='waimai6', waimaixingming='吴建国', lianxidianhua='13800138006', peisongpingtai='美团外卖', xinyuqingkuang=4 WHERE id=16;
UPDATE waimaiyuan SET waimaizhanghao='waimai7', waimaixingming='郑成功', lianxidianhua='13800138007', peisongpingtai='饿了么', xinyuqingkuang=5 WHERE id=17;
UPDATE waimaiyuan SET waimaizhanghao='waimai8', waimaixingming='王小二', lianxidianhua='13800138008', peisongpingtai='美团外卖', xinyuqingkuang=4 WHERE id=18;

-- 3. 优化小区门禁数据
UPDATE xiaoqumenjin SET kaifangshijian='06:00-23:30' WHERE id > 0;

-- 4. 优化报警信息
UPDATE baojingxinxi SET baojingneirong='发现可疑人员在该区域长时间逗留', baojingshijian='2026-04-18 10:15:00' WHERE id=1;
UPDATE baojingxinxi SET baojingneirong='门禁系统遭到强行破坏尝试', baojingshijian='2026-04-18 14:30:00' WHERE id=2;
UPDATE baojingxinxi SET baojingneirong='监控视频信号出现异常丢失', baojingshijian='2026-04-19 09:20:00' WHERE id=3;
UPDATE baojingxinxi SET baojingneirong='有人尝试使用伪造证件进入', baojingshijian='2026-04-19 18:45:00' WHERE id=4;
UPDATE baojingxinxi SET baojingneirong='发现多名外卖员未登记直接进入', baojingshijian='2026-04-20 11:10:00' WHERE id=5;
UPDATE baojingxinxi SET baojingneirong='后门监控发现异常翻墙行为', baojingshijian='2026-04-20 13:25:00' WHERE id=6;
UPDATE baojingxinxi SET baojingneirong='消防通道被违规占用报警', baojingshijian='2026-04-20 15:40:00' WHERE id=7;
UPDATE baojingxinxi SET baojingneirong='地下车库发现不明烟雾', baojingshijian='2026-04-20 16:50:00' WHERE id=8;

-- 5. 优化出入记录
UPDATE churujilu SET jinrushijian='2026-04-20 08:30:00', likaishijian='2026-04-20 08:45:00', dengjiriqi='2026-04-20' WHERE id=1;
UPDATE churujilu SET jinrushijian='2026-04-20 09:15:00', likaishijian='2026-04-20 09:30:00', dengjiriqi='2026-04-20' WHERE id=2;
UPDATE churujilu SET jinrushijian='2026-04-20 10:00:00', likaishijian='2026-04-20 10:15:00', dengjiriqi='2026-04-20' WHERE id=3;
UPDATE churujilu SET jinrushijian='2026-04-20 11:20:00', likaishijian='2026-04-20 11:40:00', dengjiriqi='2026-04-20' WHERE id=4;
UPDATE churujilu SET jinrushijian='2026-04-20 12:05:00', likaishijian='2026-04-20 12:20:00', dengjiriqi='2026-04-20' WHERE id=5;
UPDATE churujilu SET jinrushijian='2026-04-20 13:45:00', likaishijian='2026-04-20 14:00:00', dengjiriqi='2026-04-20' WHERE id=6;
UPDATE churujilu SET jinrushijian='2026-04-20 15:10:00', likaishijian='2026-04-20 15:25:00', dengjiriqi='2026-04-20' WHERE id=7;
UPDATE churujilu SET jinrushijian='2026-04-20 16:30:00', likaishijian='2026-04-20 16:50:00', dengjiriqi='2026-04-20' WHERE id=8;

-- 6. 更新所有 addtime
UPDATE baojingxinxi SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE churujilu SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE shenqingjilu SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE waimaiyuan SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE xiaoquguanliyuan SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE xiaoqumenjin SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE shipinjiankong SET addtime='2026-04-20 06:00:00', shangchuanshijian='2026-04-20' WHERE id > 0;
UPDATE users SET addtime='2026-04-20 06:00:00' WHERE id > 0;

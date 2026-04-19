import binascii

def to_hex(s):
    return "0x" + binascii.hexlify(s.encode('utf-8')).decode('ascii')

data = {
    "水径小区": to_hex("水径小区"),
    "张伟": to_hex("张伟"),
    "王芳": to_hex("王芳"),
    "李娜": to_hex("李娜"),
    "刘强": to_hex("刘强"),
    "陈杰": to_hex("陈杰"),
    "杨洋": to_hex("杨洋"),
    "黄勇": to_hex("黄勇"),
    "周静": to_hex("周静"),
    "深圳市龙岗区吉华街道水径社区一区": to_hex("深圳市龙岗区吉华街道水径社区一区"),
    "深圳市龙岗区吉华街道水径社区二区": to_hex("深圳市龙岗区吉华街道水径社区二区"),
    "深圳市龙岗区吉华街道水径社区三区": to_hex("深圳市龙岗区吉华街道水径社区三区"),
    "深圳市龙岗区吉华街道水径社区四区": to_hex("深圳市龙岗区吉华街道水径社区四区"),
    "深圳市龙岗区吉华街道水径社区五区": to_hex("深圳市龙岗区吉华街道水径社区五区"),
    "深圳市龙岗区吉华街道水径社区六区": to_hex("深圳市龙岗区吉华街道水径社区六区"),
    "深圳市龙岗区吉华街道水径社区七区": to_hex("深圳市龙岗区吉华街道水径社区七区"),
    "深圳市龙岗区吉华街道水径社区八区": to_hex("深圳市龙岗区吉华街道水径社区八区"),
    "赵铁柱": to_hex("赵铁柱"),
    "钱大锤": to_hex("钱大锤"),
    "孙木头": to_hex("孙木头"),
    "李二狗": to_hex("李二狗"),
    "周小龙": to_hex("周小龙"),
    "吴建国": to_hex("吴建国"),
    "郑成功": to_hex("郑成功"),
    "王小二": to_hex("王小二"),
    "美团外卖": to_hex("美团外卖"),
    "饿了么": to_hex("饿了么"),
    "闪送": to_hex("闪送"),
    "顺丰同城": to_hex("顺丰同城"),
    "发现可疑人员在该区域长时间逗留": to_hex("发现可疑人员在该区域长时间逗留"),
    "门禁系统遭到强行破坏尝试": to_hex("门禁系统遭到强行破坏尝试"),
    "监控视频信号出现异常丢失": to_hex("监控视频信号出现异常丢失"),
    "有人尝试使用伪造证件进入": to_hex("有人尝试使用伪造证件进入"),
    "发现多名外卖员未登记直接进入": to_hex("发现多名外卖员未登记直接进入"),
    "后门监控发现异常翻墙行为": to_hex("后门监控发现异常翻墙行为"),
    "消防通道被违规占用报警": to_hex("消防通道被违规占用报警"),
    "地下车库发现不明烟雾": to_hex("地下车库发现不明烟雾"),
    "是": to_hex("是")
}

sql = f"""USE ShuiJing;
SET NAMES utf8mb4;

-- 1. 小区管理员
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin1', guanlixingming={data["张伟"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区一区"]} WHERE id=21;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin2', guanlixingming={data["王芳"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区二区"]} WHERE id=22;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin3', guanlixingming={data["李娜"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区三区"]} WHERE id=23;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin4', guanlixingming={data["刘强"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区四区"]} WHERE id=24;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin5', guanlixingming={data["陈杰"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区五区"]} WHERE id=25;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin6', guanlixingming={data["杨洋"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区六区"]} WHERE id=26;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin7', guanlixingming={data["黄勇"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区七区"]} WHERE id=27;
UPDATE xiaoquguanliyuan SET guanlizhanghao='admin8', guanlixingming={data["周静"]}, xiaoqumingcheng={data["水径小区"]}, xiaoqudizhi={data["深圳市龙岗区吉华街道水径社区八区"]} WHERE id=28;

-- 2. 外卖员
UPDATE waimaiyuan SET waimaizhanghao='waimai1', waimaixingming={data["赵铁柱"]}, lianxidianhua='13800138001', peisongpingtai={data["美团外卖"]}, xinyuqingkuang=5 WHERE id=11;
UPDATE waimaiyuan SET waimaizhanghao='waimai2', waimaixingming={data["钱大锤"]}, lianxidianhua='13800138002', peisongpingtai={data["饿了么"]}, xinyuqingkuang=4 WHERE id=12;
UPDATE waimaiyuan SET waimaizhanghao='waimai3', waimaixingming={data["孙木头"]}, lianxidianhua='13800138003', peisongpingtai={data["美团外卖"]}, xinyuqingkuang=5 WHERE id=13;
UPDATE waimaiyuan SET waimaizhanghao='waimai4', waimaixingming={data["李二狗"]}, lianxidianhua='13800138004', peisongpingtai={data["闪送"]}, xinyuqingkuang=3 WHERE id=14;
UPDATE waimaiyuan SET waimaizhanghao='waimai5', waimaixingming={data["周小龙"]}, lianxidianhua='13800138005', peisongpingtai={data["顺丰同城"]}, xinyuqingkuang=5 WHERE id=15;
UPDATE waimaiyuan SET waimaizhanghao='waimai6', waimaixingming={data["吴建国"]}, lianxidianhua='13800138006', peisongpingtai={data["美团外卖"]}, xinyuqingkuang=4 WHERE id=16;
UPDATE waimaiyuan SET waimaizhanghao='waimai7', waimaixingming={data["郑成功"]}, lianxidianhua='13800138007', peisongpingtai={data["饿了么"]}, xinyuqingkuang=5 WHERE id=17;
UPDATE waimaiyuan SET waimaizhanghao='waimai8', waimaixingming={data["王小二"]}, lianxidianhua='13800138008', peisongpingtai={data["美团外卖"]}, xinyuqingkuang=4 WHERE id=18;

-- 3. 报警信息
UPDATE baojingxinxi SET baojingneirong={data["发现可疑人员在该区域长时间逗留"]}, baojingshijian='2026-04-18 10:15:00' WHERE id=1;
UPDATE baojingxinxi SET baojingneirong={data["门禁系统遭到强行破坏尝试"]}, baojingshijian='2026-04-18 14:30:00' WHERE id=2;
UPDATE baojingxinxi SET baojingneirong={data["监控视频信号出现异常丢失"]}, baojingshijian='2026-04-19 09:20:00' WHERE id=3;
UPDATE baojingxinxi SET baojingneirong={data["有人尝试使用伪造证件进入"]}, baojingshijian='2026-04-19 18:45:00' WHERE id=4;
UPDATE baojingxinxi SET baojingneirong={data["发现多名外卖员未登记直接进入"]}, baojingshijian='2026-04-20 11:10:00' WHERE id=5;
UPDATE baojingxinxi SET baojingneirong={data["后门监控发现异常翻墙行为"]}, baojingshijian='2026-04-20 13:25:00' WHERE id=6;
UPDATE baojingxinxi SET baojingneirong={data["消防通道被违规占用报警"]}, baojingshijian='2026-04-20 15:40:00' WHERE id=7;
UPDATE baojingxinxi SET baojingneirong={data["地下车库发现不明烟雾"]}, baojingshijian='2026-04-20 16:50:00' WHERE id=8;

-- 4. 优化时间
UPDATE baojingxinxi SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE churujilu SET addtime='2026-04-20 06:00:00', jinrushijian='2026-04-20 08:30:00', likaishijian='2026-04-20 09:00:00', dengjiriqi='2026-04-20' WHERE id > 0;
UPDATE shenqingjilu SET sfsh={data["是"]}, addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE waimaiyuan SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE xiaoquguanliyuan SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE xiaoqumenjin SET addtime='2026-04-20 06:00:00' WHERE id > 0;
UPDATE shipinjiankong SET addtime='2026-04-20 06:00:00', shangchuanshijian='2026-04-20' WHERE id > 0;
UPDATE users SET addtime='2026-04-20 06:00:00' WHERE id > 0;
"""

with open("fix_chinese_final.sql", "w", encoding="ascii") as f:
    f.write(sql)

print("Generated fix_chinese_final.sql with HEX values.")

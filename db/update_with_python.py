import mysql.connector

def update_db():
    try:
        conn = mysql.connector.connect(
            host="127.0.0.1",
            user="root",
            password="123456",
            database="ShuiJing",
            charset='utf8mb4'
        )
        cursor = conn.cursor()

        queries = [
            # 1. 小区管理员
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin1', '张伟', '水径小区', '吉华街道水径社区一区', 21)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin2', '王芳', '水径小区', '吉华街道水径社区二区', 22)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin3', '李娜', '水径小区', '吉华街道水径社区三区', 23)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin4', '刘强', '水径小区', '吉华街道水径社区四区', 24)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin5', '陈杰', '水径小区', '吉华街道水径社区五区', 25)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin6', '杨洋', '水径小区', '吉华街道水径社区六区', 26)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin7', '黄勇', '水径小区', '吉华街道水径社区七区', 27)),
            ("UPDATE xiaoquguanliyuan SET guanlizhanghao=%s, guanlixingming=%s, xiaoqumingcheng=%s, xiaoqudizhi=%s WHERE id=%s", ('admin8', '周静', '水径小区', '吉华街道水径社区八区', 28)),

            # 2. 外卖员
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai1', '赵铁柱', '13800138001', '美团外卖', 5, 11)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai2', '钱大锤', '13800138002', '饿了么', 4, 12)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai3', '孙木头', '13800138003', '美团外卖', 5, 13)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai4', '李二狗', '13800138004', '闪送', 3, 14)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai5', '周小龙', '13800138005', '顺丰同城', 5, 15)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai6', '吴建国', '13800138006', '美团外卖', 4, 16)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai7', '郑成功', '13800138007', '饿了么', 5, 17)),
            ("UPDATE waimaiyuan SET waimaizhanghao=%s, waimaixingming=%s, lianxidianhua=%s, peisongpingtai=%s, xinyuqingkuang=%s WHERE id=%s", ('waimai8', '王小二', '13800138008', '美团外卖', 4, 18)),

            # 3. 报警信息
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('发现可疑人员在该区域长时间逗留', '2026-04-18 10:15:00', 1)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('门禁系统遭到强行破坏尝试', '2026-04-18 14:30:00', 2)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('监控视频信号出现异常丢失', '2026-04-19 09:20:00', 3)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('有人尝试使用伪造证件进入', '2026-04-19 18:45:00', 4)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('发现多名外卖员未登记直接进入', '2026-04-20 11:10:00', 5)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('后门监控发现异常翻墙行为', '2026-04-20 13:25:00', 6)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('消防通道被违规占用报警', '2026-04-20 15:40:00', 7)),
            ("UPDATE baojingxinxi SET baojingneirong=%s, baojingshijian=%s WHERE id=%s", ('地下车库发现不明烟雾', '2026-04-20 16:50:00', 8)),

            # 4. 出入记录 (主要更新时间)
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 08:30:00', '2026-04-20 08:45:00', '2026-04-20', 1)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 09:15:00', '2026-04-20 09:30:00', '2026-04-20', 2)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 10:00:00', '2026-04-20 10:15:00', '2026-04-20', 3)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 11:20:00', '2026-04-20 11:40:00', '2026-04-20', 4)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 12:05:00', '2026-04-20 12:20:00', '2026-04-20', 5)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 13:45:00', '2026-04-20 14:00:00', '2026-04-20', 6)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 15:10:00', '2026-04-20 15:25:00', '2026-04-20', 7)),
            ("UPDATE churujilu SET jinrushijian=%s, likaishijian=%s, dengjiriqi=%s WHERE id=%s", ('2026-04-20 16:30:00', '2026-04-20 16:50:00', '2026-04-20', 8)),

            # 5. 其他全局更新
            ("UPDATE xiaoqumenjin SET kaifangshijian=%s WHERE id > 0", ('06:00-23:30',)),
            ("UPDATE baojingxinxi SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',)),
            ("UPDATE churujilu SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',)),
            ("UPDATE shenqingjilu SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',)),
            ("UPDATE waimaiyuan SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',)),
            ("UPDATE xiaoquguanliyuan SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',)),
            ("UPDATE xiaoqumenjin SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',)),
            ("UPDATE shipinjiankong SET addtime=%s, shangchuanshijian=%s WHERE id > 0", ('2026-04-20 06:00:00', '2026-04-20')),
            ("UPDATE users SET addtime=%s WHERE id > 0", ('2026-04-20 06:00:00',))
        ]

        for query, params in queries:
            cursor.execute(query, params)

        conn.commit()
        print("Database optimization completed successfully!")

    except mysql.connector.Error as err:
        print(f"Error: {err}")
    finally:
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()

if __name__ == "__main__":
    update_db()

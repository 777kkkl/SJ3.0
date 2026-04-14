import pymysql

# 连接数据库，设置字符集
conn = pymysql.connect(
    host='localhost',
    user='root',
    password='123456',
    database='springboot79a1788k',
    charset='utf8mb4'
)

cursor = conn.cursor()

# 更新数据
updates = [
    ('管理账号 1', '管理姓名 1', '水径小区', '1 号楼', 9),
    ('管理账号 2', '管理姓名 2', '水径小区', '2 号楼', 10),
    ('管理账号 5', '管理姓名 5', '水径小区', '5 号楼', 11),
    ('管理账号 6', '管理姓名 6', '水径小区', '6 号楼', 12),
    ('管理账号 3', '管理姓名 3', '水径小区', '3 号楼', 13),
    ('管理账号 7', '管理姓名 7', '水径小区', '7 号楼', 14),
    ('管理账号 4', '管理姓名 4', '水径小区', '4 号楼', 15),
    ('管理账号 8', '管理姓名 8', '水径小区', '8 号楼', 16),
]

for guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi, id in updates:
    sql = """
    UPDATE shenqingjilu 
    SET guanlizhanghao = %s, 
        guanlixingming = %s, 
        xiaoqumingcheng = %s, 
        xiaoqudizhi = %s 
    WHERE id = %s
    """
    cursor.execute(sql, (guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi, id))
    print(f"Updated id {id}")

conn.commit()

# 验证结果
cursor.execute("SELECT id, guanlizhanghao, guanlixingming, xiaoqumingcheng, xiaoqudizhi FROM shenqingjilu WHERE id >= 9 ORDER BY id")
results = cursor.fetchall()
print("\n验证结果:")
for row in results:
    print(f"ID: {row[0]}, 管理账号：{row[1]}, 管理姓名：{row[2]}, 小区：{row[3]}, 地址：{row[4]}")

cursor.close()
conn.close()

print("\n更新完成！")

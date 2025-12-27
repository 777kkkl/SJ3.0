import os

def replace_deep_in_file(file_path):
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
        
        if '/deep/' in content:
            new_content = content.replace('/deep/', '::v-deep ')
            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(new_content)
            print(f"Updated: {file_path}")
        else:
            print(f"Skipped (no /deep/ found): {file_path}")
            
    except Exception as e:
        print(f"Error processing {file_path}: {e}")

files = [
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\login.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\register.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\xiaoqumenjin\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\xiaoqumenjin\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\xiaoquguanliyuan\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\xiaoquguanliyuan\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\waimaiyuan\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\waimaiyuan\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\users\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\users\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\syslog\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\syslog\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\shipinjiankong\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\shipinjiankong\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\shenqingjilu\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\shenqingjilu\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\config\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\config\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\churujilu\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\churujilu\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\baojingxinxi\add-or-update.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules\baojingxinxi\list.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\center.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\update-password.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\components\index\TagsView\ScrollPane.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\components\index\IndexAsideStatic.vue",
    r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\components\common\BreadCrumbs.vue"
]

for file in files:
    replace_deep_in_file(file)


file_path = r"d:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\components\index\IndexAsideStatic.vue"

try:
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    new_content = content.replace('font-size: inherit', 'font-size: 14px')
    
    if content != new_content:
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(new_content)
        print(f"Successfully updated {file_path}")
    else:
        print(f"No changes made to {file_path}")
        
except Exception as e:
    print(f"Error: {e}")

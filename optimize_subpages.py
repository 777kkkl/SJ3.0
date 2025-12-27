import os
import re

def optimize_file(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    original_content = content
    
    # 1. Replace Color Codes
    # Old Red -> New Blue (#1890ff)
    content = content.replace('#A40000', '#1890ff')
    content = content.replace('rgba(164, 0, 0, 1)', '#1890ff')
    content = content.replace('rgba(255, 0, 0, 1)', '#1890ff')
    
    # Hover background (approximate match for the transparency used)
    content = content.replace('#A4000030', 'rgba(24, 144, 255, 0.2)')
    
    # 2. Standardize Button Types
    # Replace type="success" with type="primary" to match the blue theme
    # (Element UI's success is green, but the old code overrode it with red styles. 
    # Switching to primary (blue) is safer and cleaner).
    content = content.replace('type="success"', 'type="primary"')
    
    # 3. Clean up specific inline styles if necessary
    # Example: removing border colors that might clash, but color replacement covers most.
    
    if content != original_content:
        print(f"Optimizing: {file_path}")
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(content)

def main():
    base_dir = r'd:\JAVA\bibi\springboot79a1788k\src\main\resources\admin\admin\src\views\modules'
    
    for root, dirs, files in os.walk(base_dir):
        for file in files:
            if file.endswith('.vue'):
                file_path = os.path.join(root, file)
                optimize_file(file_path)

if __name__ == '__main__':
    main()

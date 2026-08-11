import os
import zipfile
import re

with zipfile.ZipFile('Salesforce_Theme_Icons.zip', 'r') as zip_ref:
    zip_ref.extractall('Theme_Extracted_2')

for root, dirs, files in os.walk("Theme_Extracted_2"):
    for f in files:
        if f.endswith('.svg'):
            path = os.path.join(root, f)
            try:
                with open(path, 'r', encoding='utf-8') as file:
                    content = file.read()
                content = re.sub(r'fill="#[0-9a-fA-F]+"', 'fill="#005FB2"', content)
                with open(path, 'w', encoding='utf-8') as file:
                    file.write(content)
            except Exception as e:
                pass

from PIL import Image
img = Image.new('RGB', (1080, 1920), color = '#F8F9FA')
img.save('Theme_Extracted_2/MainBackground.png')

def zipdir(path, ziph):
    for root, dirs, files in os.walk(path):
        for f in files:
            file_path = os.path.join(root, f)
            rel_path = os.path.relpath(file_path, path)
            arcname = rel_path.replace(os.sep, '/')
            ziph.write(file_path, arcname)

with zipfile.ZipFile('Salesforce_Theme_Icons_Maco_2.zip', 'w', zipfile.ZIP_DEFLATED) as zipf:
    zipdir('Theme_Extracted_2', zipf)

print("Fixed theme zip created.")

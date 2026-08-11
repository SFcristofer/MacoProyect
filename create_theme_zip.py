import os
import zipfile

def zipdir(path, ziph):
    for root, dirs, files in os.walk(path):
        for file in files:
            file_path = os.path.join(root, file)
            rel_path = os.path.relpath(file_path, path)
            arcname = rel_path.replace(os.sep, '/')
            ziph.write(file_path, arcname)

if __name__ == '__main__':
    zipf = zipfile.ZipFile('Salesforce_Theme_Icons_Maco.zip', 'w', zipfile.ZIP_DEFLATED)
    zipdir('Theme_Extracted', zipf)
    zipf.close()
    print("Theme zip created successfully.")

import os
import zipfile

def zipdir(path, ziph):
    for root, dirs, files in os.walk(path):
        for file in files:
            file_path = os.path.join(root, file)
            # Create a relative path for the zip, ensuring forward slashes
            rel_path = os.path.relpath(file_path, path)
            arcname = rel_path.replace(os.sep, '/')
            ziph.write(file_path, arcname)

if __name__ == '__main__':
    zipf = zipfile.ZipFile('Plantilla_Referencia_fixed.zip', 'w', zipfile.ZIP_DEFLATED)
    zipdir('Plantilla_Extract', zipf)
    zipf.close()
    print("Zip created successfully.")

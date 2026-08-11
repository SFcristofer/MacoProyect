from PIL import Image
import base64

img = Image.open('C:/Users/crist/.gemini/antigravity-cli/brain/fd6e0106-4e80-40e1-9d2c-0d217bf1134e/.user_uploaded/uploaded_media_1785984877090.png').convert('RGBA')
datas = img.getdata()

new_data = []
for item in datas:
    # Remove pixels close to black/dark grey
    if item[0] < 50 and item[1] < 50 and item[2] < 50:
        new_data.append((255, 255, 255, 0))
    else:
        new_data.append(item)

img.putdata(new_data)
img.save('transparent_logo.png', 'PNG')

with open('transparent_logo.png', 'rb') as f:
    b64 = base64.b64encode(f.read()).decode('utf-8')

svg = f"""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 294 108" width="100%" height="100%">
  <image href="data:image/png;base64,{b64}" width="100%" height="100%" preserveAspectRatio="xMidYMid meet"/>
</svg>"""

with open('C:/Users/crist/OneDrive/Documentos/Salesforce Technovalue Job/MACOPROYECT/Plantilla_Extract/app/clockwork/LogoSalesforce.svg', 'w') as f:
    f.write(svg)

print("SVG fixed.")

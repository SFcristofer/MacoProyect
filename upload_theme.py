import json
import subprocess
import urllib.request
import base64

res = subprocess.run(['sf', 'org', 'display', '--json'], stdout=subprocess.PIPE, text=True, shell=True)
data = json.loads(res.stdout)
token = data['result']['accessToken']
instance_url = data['result']['instanceUrl']

with open('Salesforce_Theme_Icons_Maco_2.zip', 'rb') as f:
    zip_data = f.read()
    b64_data = base64.b64encode(zip_data).decode('utf-8')

payload = json.dumps({
    "Title": "Salesforce_Theme_Icons_Maco",
    "PathOnClient": "Salesforce_Theme_Icons_Maco.zip",
    "VersionData": b64_data,
    "FirstPublishLocationId": "a2OWD00000DPo292AD"
}).encode('utf-8')

url = f"{instance_url}/services/data/v67.0/sobjects/ContentVersion"
req = urllib.request.Request(url, data=payload, headers={'Authorization': f'Bearer {token}', 'Content-Type': 'application/json'})

try:
    with urllib.request.urlopen(req) as response:
        result = json.loads(response.read().decode('utf-8'))
        print("Success:", result)
        
        # update theme record
        cv_id = result['id']
        payload2 = json.dumps({
            "cgc_sync__Attachment_Id__c": cv_id,
            "cgc_sync__Attachment_Name__c": "Salesforce_Theme_Icons_Maco.zip"
        }).encode('utf-8')
        url2 = f"{instance_url}/services/data/v67.0/sobjects/cgc_sync__Sync_Mobile_App_Theme__c/a2OWD00000DPo292AD"
        req2 = urllib.request.Request(url2, data=payload2, headers={'Authorization': f'Bearer {token}', 'Content-Type': 'application/json'}, method='PATCH')
        urllib.request.urlopen(req2)
        print("Theme record updated.")
        
except Exception as e:
    print("Error:", e.read().decode('utf-8') if hasattr(e, 'read') else str(e))

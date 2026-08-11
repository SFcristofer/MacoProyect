import json
import subprocess
import urllib.request

res = subprocess.run(['sf', 'org', 'display', '--json'], stdout=subprocess.PIPE, text=True, shell=True)
data = json.loads(res.stdout)
token = data['result']['accessToken']
instance_url = data['result']['instanceUrl']

url = f"{instance_url}/services/data/v67.0/sobjects/ContentVersion/068WD00000CdDjFYAV/VersionData"
req = urllib.request.Request(url, headers={'Authorization': f'Bearer {token}'})

with urllib.request.urlopen(req) as response, open('Salesforce_Theme_Icons.zip', 'wb') as out_file:
    data = response.read()
    out_file.write(data)

import pandas as pd
import requests

url = 'https://pm25.gistda.or.th/rest/getPm25byProvince'
response = requests.get(url)
json_data = response.json()

df = pd.DataFrame(json_data['data'])
df.to_csv('C:/Users/Public/gistda_pm2.5.csv', index=False, encoding='utf-8-sig')
print("Saved successfully!")
import pandas as pd, random
from datetime import datetime, timedelta

rows=[]
start=datetime(2026,11,1)
for i in range(500):
    rows.append({
        "timestamp": start+timedelta(minutes=30*i),
        "sensor_id": random.choice(["SENSOR_01","SENSOR_02","SENSOR_03"]),
        "temperature": round(random.uniform(18,38),2),
        "humidity": round(random.uniform(30,90),2)
    })
pd.DataFrame(rows).to_csv("iot_sensor_data.csv",index=False)
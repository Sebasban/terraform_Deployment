import json
import os
import pandas as pd

def handler(event, context):
    stage = os.getenv("STAGE", "dev")
    data = [{"cat": "A", "v": 10}, {"cat": "B", "v": 7}, {"cat": "A", "v": 5}]
    df = pd.DataFrame(data)
    grouped = df.groupby("cat")["v"].sum().reset_index()
    return {
        "statusCode": 200,
        "body": json.dumps({"stage": stage, "agg": grouped.to_dict(orient="records")})
    }

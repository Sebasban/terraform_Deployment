import json
import pandas as pd
import os

def handler(event, context):
    stage = os.getenv("STAGE", "default")
    df = pd.DataFrame({"user": ["Ana", "Luis", "Sofi"], "score": [90, 75, 88]})
    out = df.describe(include="all").to_dict()
    return {"statusCode": 200, "body": json.dumps(out), "test_stage":f'{stage}'}

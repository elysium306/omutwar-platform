import json
import boto3
import os

s3 = boto3.client('s3')

def handler(event, context):
    # Basic ETL demo: read object, uppercase its contents, write to processed bucket
    for rec in event.get('Records', []):
        bucket = rec['s3']['bucket']['name']
        key = rec['s3']['object']['key']
        if not key.startswith('incoming/'):
            continue
        try:
            resp = s3.get_object(Bucket=bucket, Key=key)
            body = resp['Body'].read().decode('utf-8')
            processed = body.upper()
            target_bucket = os.environ.get('PROCESSED_BUCKET')
            target_key = key.replace('incoming/', 'processed/')
            if not target_bucket:
                print('PROCESSED_BUCKET not set; skipping write')
                continue
            s3.put_object(Bucket=target_bucket, Key=target_key, Body=processed.encode('utf-8'))
            print(f"Processed {bucket}/{key} -> {target_bucket}/{target_key}")
        except Exception as e:
            print('ETL error:', e)
    return { 'status': 'ok' }

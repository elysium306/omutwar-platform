import json

def handler(event, context):
    # Minimal inference: echo input or run a trivial rule
    try:
        body = event.get('body') if isinstance(event, dict) else None
        if body:
            payload = json.loads(body)
            text = payload.get('text', '')
            # trivial rule: classify length
            label = 'long' if len(text) > 50 else 'short'
            return { 'statusCode': 200, 'body': json.dumps({'label': label, 'length': len(text)}) }
    except Exception as e:
        return { 'statusCode': 500, 'body': json.dumps({'error': str(e)}) }
    return { 'statusCode': 400, 'body': json.dumps({'error': 'no input'}) }

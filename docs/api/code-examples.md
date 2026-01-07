# Code Examples

bash

```bash
curl -H "x-api-key: $API_KEY" https://api.omutwar.com/health
```

Python

```python
import requests
resp = requests.get('https://api.omutwar.com/etl/status', params={'pipeline':'daily-ingest'}, headers={'x-api-key': '...'} )
print(resp.json())
```

JavaScript (node)

```javascript
const fetch = require('node-fetch');
fetch('https://api.omutwar.com/health', {
	headers: { 'x-api-key': process.env.API_KEY },
})
	.then((r) => r.json())
	.then(console.log);
```

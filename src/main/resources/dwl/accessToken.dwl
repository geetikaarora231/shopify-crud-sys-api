%dw 2.0
output application/json
---
{
    "host": p('sapi.host'),
    "method": p('sapi.post.method'),
    "path": p('sapi.oauthpath'),
    "queryParams":{
        "grant_type": "client_credentials",
        "client_id": p('secure::shopify.client_id'),
        "client_secret" : p('secure::shopify.client_secret')
    }
    }

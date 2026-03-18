%dw 2.0
output application/json
---
{
    "host": p('sapi.host'),
    "method": p('sapi.post.method'),
    "path": p('sapi.path'),
    "headers":{
    	"X-Shopify-Access-Token": vars.token
    } ,
    "body":{
  "customer": {
    "first_name": payload.firstName,
    "last_name": payload.lastName,
    "email": payload.email,
    "metafields": [
      {
        "namespace": "custom",
        "key": "external_id",
        "value": payload.externalId,
        "type": "number_integer"
      }
    ]
  }
}
}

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
    "body": {
  "query": "{ customer(id: \"gid://shopify/Customer/"++ vars.externalId ++"\") { id firstName lastName email metafields(first:10){ edges{ node{ namespace key value }}}}}"
}

}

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
  "query": "query { customers(first: 50) { edges { node { id firstName lastName email phone createdAt metafields(first:10){ edges{ node{ namespace key value }}} } } pageInfo { hasNextPage endCursor } } }"
}

}

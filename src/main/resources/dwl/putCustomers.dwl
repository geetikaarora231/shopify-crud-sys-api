%dw 2.0
output application/json

var customerInput =
"id: \"gid://shopify/Customer/" ++ (vars.externalId as String) ++ "\"" ++
" firstName: \"" ++ payload.firstName ++ "\"" ++
" lastName: \"" ++ payload.lastName ++ "\"" ++
" email: \"" ++ payload.email ++ "\"" ++
" metafields: [{ namespace: \"custom\" key: \"external_id\" value: \"" ++ (payload.externalId as String) ++ "\" type: \"number_integer\" }]"

---
{
    host: p('sapi.host'),
    method: p('sapi.post.method'),
    path: p('sapi.path'),
    headers: {
        "X-Shopify-Access-Token": vars.token,
        "Content-Type": "application/json"
    },
    body: {
        query:
        "mutation { customerUpdate(input: {" 
        ++ customerInput ++ 
        "}) { customer { id firstName lastName email metafields(first:5){edges{node{key value}}}} userErrors { field message } } }"
    }
}
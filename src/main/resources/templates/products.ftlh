<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Products</title>
 </head>
 <body>

 <h1>Products</h1>
    <#list products as p>
    <p>${p.name}</p>
    </#list>
 </body>
 </html>

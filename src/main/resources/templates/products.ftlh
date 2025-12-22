<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Products</title>
 </head>
 <body>

 <h1>Products</h1>

    <#list products as p>
            <div><b>${p.name}</b> - ${p.description}

            <form action="/products/delete" method="get" style="display:inline">

            <input type="hidden" name="id" value="${p.id}">

            <button type="submit">Delete</button>
        </form>
        <form action="/products/edit" method="get" style="display:inline">
            <input type="hidden" name="id" value="${p.id}">
            <button type="submit">Edit</button>
        </form>
        </div>
    </#list>

 </body>
 </html>

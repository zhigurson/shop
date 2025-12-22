<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Delete product</title>
 </head>
 <body>
<h1> Are you sure to delete ${product.name} ? </h1>
        <form action="/products/delete" method="post" >

        <input type="hidden" name="id" value="${product.id}">

        <button type="submit" >Yes</button>
         </form>

         <form action="/products" method="get" >

                 <button type="submit" >No</button>
                  </form>
 </body>
 </html>

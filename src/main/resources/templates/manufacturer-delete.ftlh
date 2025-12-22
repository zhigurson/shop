<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Delete product</title>
 </head>
 <body>
<h1> Are you sure to delete ${manufacturer.name} ? </h1>
        <form action="/manufacturers/delete" method="post" >

        <input type="hidden" name="id" value="${manufacturer.id}">

        <button type="submit" >Yes</button>
         </form>

         <form action="/manufacturers" method="get" >

                 <button type="submit" >No</button>
                  </form>
 </body>
 </html>

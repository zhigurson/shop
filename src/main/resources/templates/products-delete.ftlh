<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Delete product</title>
 </head>
 <body>
 <header>
     <nav>
         <a href="/"> Главная</a> |
         <a href="/products"> Товары</a> |
         <a href="/manufacturers"> Производители</a>
     </nav>
     <hr>
 </header>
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

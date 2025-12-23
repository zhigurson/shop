<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Delete category</title>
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
<h1> Are you sure to delete ${category.name} ? </h1>
        <form action="/categories/delete" method="post" >

        <input type="hidden" name="id" value="${category.id}">

        <button type="submit" >Yes</button>
         </form>

         <form action="/categories" method="get" >

                 <button type="submit" >No</button>
                  </form>
 </body>
 </html>

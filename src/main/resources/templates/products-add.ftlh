<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Add product</title>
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
<h1> Вы хотите добавить товар ${product.name} ? </h1>
<#if error??>
    <p style="color:red;">${error}</p>
</#if>
        <form action="/products/add" method="post" >
        <input type="hidden" name="id" value="${product.id}">
        <input type="email" name="email" placeholder="email" required >
        <input type="number" name="quantity" placeholder="quantity" required >

        <button type="submit" >Yes</button>
         </form>

         <form action="/products" method="get" >

                 <button type="submit" >No</button>
                  </form>
 </body>
 </html>

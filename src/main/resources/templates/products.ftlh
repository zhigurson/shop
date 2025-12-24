<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Products</title>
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
 <h1>Products</h1>

    <#list products as p>
            <div><a href="/products/view?id=${p.id}"><b>${p.name}</b> </a>- ${p.description}

         <form action="/products/delete" method="get" style="display:inline">
         <input type="hidden" name="id" value="${p.id}">
         <button type="submit">удалить</button>
        </form>
        <form action="/products/edit" method="get" style="display:inline">
            <input type="hidden" name="id" value="${p.id}">
            <button type="submit">изменить</button>
        </form>
        <form action="/products/add" method="get" style="display:inline">
            <input type="hidden" name="id" value="${p.id}">
            <button type="submit">добавить в корзину</button>
        </form>
        </div>
    </#list>

 </body>
 </html>

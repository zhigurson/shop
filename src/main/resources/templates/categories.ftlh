<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>categories</title>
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
 <h1>categories</h1>
   <#list categories as c>
       <div>
          <a href="/categories/view?id=${c.id}" <b>${c.name}</b></a> — ${c.description}

           <form action="/categories/delete" method="get" style="display:inline;">
               <input type="hidden" name="id" value="${c.id}">
               <button type="submit">Delete</button>
           </form>
             <form action="/categories/edit" method="get" style="display:inline">
                       <input type="hidden" name="id" value="${c.id}">
                       <button type="submit">Edit</button>
                   </form>
       </div>
   </#list>



 </body>
 </html>

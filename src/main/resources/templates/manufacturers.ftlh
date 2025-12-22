<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Manufacturers</title>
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
 <h1>Manufacturers</h1>
   <#list manufacturers as m>
       <div>
          <a href="/manufacturers/view?id=${m.id}" <b>${m.name}</b></a> — ${m.description}

           <form action="/manufacturers/delete" method="get" style="display:inline;">
               <input type="hidden" name="id" value="${m.id}">
               <button type="submit">Delete</button>
           </form>
             <form action="/manufacturers/edit" method="get" style="display:inline">
                       <input type="hidden" name="id" value="${m.id}">
                       <button type="submit">Edit</button>
                   </form>
       </div>
   </#list>



 </body>
 </html>

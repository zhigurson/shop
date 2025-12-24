<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Clients</title>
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
 <h1>Clients</h1>

    <#list clients as c>
         <p>${c.name}-${c.email}</p>
    </#list>

 </body>
 </html>

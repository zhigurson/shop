<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Create manufacturer</title>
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

 <h1>Create category</h1>
<form action="/categories/create" method="post">
        <p> <input type="text" name="name" placeholder="name"></p>
        <p> <input type="text" name="description" placeholder="description"></p>
        <button type="submit">Create</button>
 </form>
 </body>
 </html>

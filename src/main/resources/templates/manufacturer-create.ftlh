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

 <h1>Create manufacturer</h1>
<form action="/manufacturers/create" method="post">
        <p> <input type="text" name="name" placeholder="name"></p>
        <p> <input type="text" name="description" placeholder="description"></p>
        <button type="submit">Create</button>
 </form>
 </body>
 </html>

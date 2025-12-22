<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit manufacturer</title>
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
<h1>Edit manufacturer</h1>
<form action="/manufacturers/edit" method="post">
    <input type="hidden" name="id" value="${manufacturer.id}">
    <p>
        <input type="text" name="name"
               value="${manufacturer.name}">
    </p>
    <p>
        <input type="text" name="description"
               value="${manufacturer.description}">
    </p>

    <button type="submit">Save</button>
</form>

<form action="/manufacturers" method="get">
    <button type="submit">Cancel</button>
</form>

</body>
</html>

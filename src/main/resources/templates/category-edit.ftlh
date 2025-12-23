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
<h1>Edit category</h1>
<form action="/categories/edit" method="post">
    <input type="hidden" name="id" value="${category.id}">
    <p>
        <input type="text" name="name"
               value="${category.name}">
    </p>
    <p>
        <input type="text" name="description"
               value="${category.description}">
    </p>

    <button type="submit">Save</button>
</form>

<form action="/categories" method="get">
    <button type="submit">Cancel</button>
</form>

</body>
</html>

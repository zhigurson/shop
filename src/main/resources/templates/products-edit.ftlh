<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit product</title>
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
<h1>Edit product</h1>
<form action="/products/edit" method="post">
    <input type="hidden" name="id" value="${product.id}">
    <p>
        <input type="text" name="name"
               value="${product.name}">
    </p>
    <p>
        <input type="text" name="description"
               value="${product.description}">
    </p>
    <p>
        <input type="number" name="price"
               value="${product.price}">
    </p>
            <input type="hidden" name="manufacturerId"
                   value="${product.manufacturerId}">
    <br><br>

    <button type="submit">Save</button>
</form>

<form action="/products" method="get">
    <button type="submit">Cancel</button>
</form>

</body>
</html>

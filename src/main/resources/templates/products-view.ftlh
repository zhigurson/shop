<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Просмотр товара</title>
</head>
<body>

<#include "header.ftlh">

<h1>${product.name}</h1>

<p>
    <b>Описание:</b><br>
    ${product.description}
</p>

<p>
    <b>Цена:</b><br>
    ${product.price}
</p>

<p>
    <b>Производитель:</b><br>
    ${manufacturer.name}
</p>

<hr>

<a href="/products">← Вернуться к списку товаров</a>

</body>
</html>

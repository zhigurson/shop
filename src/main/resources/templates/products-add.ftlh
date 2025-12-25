<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Добавление товара в корзину</title>
</head>
<body>

<#include "header.ftlh">

<h1>Добавить товар в корзину</h1>

<p>
    Вы хотите добавить товар
    <b>${product.name}</b>?
</p>

<#if error??>
    <p style="color:red;">${error}</p>
</#if>

<form action="/products/add" method="post">
    <input type="hidden" name="id" value="${product.id}">

    <p>
        <input type="email"
               name="email"
               placeholder="Введите email клиента"
               required>
    </p>

    <p>
        <input type="number"
               name="quantity"
               placeholder="Количество"
               min="1"
               required>
    </p>

    <button type="submit">Добавить</button>
</form>

<form action="/products" method="get">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

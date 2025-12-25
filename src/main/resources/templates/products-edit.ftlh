<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Редактирование товара</title>
</head>
<body>

<#include "header.ftlh">

<h1>Редактирование товара</h1>

<form action="/products/edit" method="post">
    <input type="hidden" name="id" value="${product.id}">
    <input type="hidden" name="manufacturerId" value="${product.manufacturerId}">

    <p>
        <label>Название товара</label><br>
        <input type="text" name="name" value="${product.name}" required>
    </p>

    <p>
        <label>Описание</label><br>
        <input type="text" name="description" value="${product.description}">
    </p>

    <p>
        <label>Цена</label><br>
        <input type="number" name="price" value="${product.price}" required>
    </p>

    <button type="submit">Сохранить</button>
</form>

<form action="/products" method="get" style="margin-top:10px;">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

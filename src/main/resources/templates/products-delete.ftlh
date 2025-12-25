<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Удаление товара</title>
</head>
<body>

<#include "header.ftlh">

<h1>Удаление товара</h1>

<p>
    Вы уверены, что хотите удалить товар
    <strong>${product.name}</strong>?
</p>

<form action="/products/delete" method="post" style="display:inline">
    <input type="hidden" name="id" value="${product.id}">
    <button type="submit"">Да, удалить</button>
</form>

<form action="/products" method="get" style="display:inline">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

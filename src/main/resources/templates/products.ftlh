<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Товары</title>
</head>
<body>

<#include "header.ftlh">

<h1>Список товаров</h1>

<#list products as p>
    <div style="margin-bottom:10px;">
        <a href="/products/view?id=${p.id}">
            <b>${p.name}</b>
        </a>
        — ${p.description}

        <form action="/products/delete" method="get" style="display:inline;">
            <input type="hidden" name="id" value="${p.id}">
            <button type="submit">Удалить</button>
        </form>

        <form action="/products/edit" method="get" style="display:inline;">
            <input type="hidden" name="id" value="${p.id}">
            <button type="submit">Изменить</button>
        </form>

        <form action="/products/add" method="get" style="display:inline;">
            <input type="hidden" name="id" value="${p.id}">
            <button type="submit">Добавить в корзину</button>
        </form>
    </div>
</#list>

</body>
</html>

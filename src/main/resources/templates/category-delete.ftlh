<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Удаление категории</title>
</head>
<body>

<#include "header.ftlh">

<h1>Удаление категории</h1>

<p>
    Вы уверены, что хотите удалить категорию
    <b>${category.name}</b>?
</p>

<form action="/categories/delete" method="post">
    <input type="hidden" name="id" value="${category.id}">
    <button type="submit">Да, удалить</button>
</form>

<form action="/categories" method="get">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

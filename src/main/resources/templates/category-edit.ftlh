<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Редактирование категории</title>
</head>
<body>

<#include "header.ftlh">

<h1>Редактировать категорию</h1>

<form action="/categories/edit" method="post">
    <input type="hidden" name="id" value="${category.id}">

    <p>
        <input type="text" name="name"
               value="${category.name}" required>
    </p>

    <p>
        <input type="text" name="description"
               value="${category.description}">
    </p>

    <button type="submit">Сохранить</button>
</form>

<form action="/categories" method="get">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

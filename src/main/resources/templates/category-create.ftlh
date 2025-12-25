<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Создание категории</title>
</head>
<body>

<#include "header.ftlh">

<h1>Создать категорию</h1>

<form action="/categories/create" method="post">
    <p>
        <input type="text" name="name" placeholder="Название категории" required>
    </p>
    <p>
        <input type="text" name="description" placeholder="Описание">
    </p>
    <button type="submit">Создать</button>
</form>

</body>
</html>

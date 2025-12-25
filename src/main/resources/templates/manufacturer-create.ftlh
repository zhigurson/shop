<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Создание производителя</title>
</head>
<body>

<#include "header.ftlh">

<h1>Создать производителя</h1>

<form action="/manufacturers/create" method="post">
    <p>
        <input type="text" name="name" placeholder="Название производителя" required>
    </p>
    <p>
        <input type="text" name="description" placeholder="Описание">
    </p>
    <button type="submit">Создать</button>
</form>

</body>
</html>

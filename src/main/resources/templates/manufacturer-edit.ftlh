<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Редактирование производителя</title>
</head>
<body>

<#include "header.ftlh">

<h1>Редактирование производителя</h1>

<form action="/manufacturers/edit" method="post">
    <input type="hidden" name="id" value="${manufacturer.id}">

    <p>
        <input type="text"
               name="name"
               value="${manufacturer.name}"
               placeholder="Название производителя"
               required>
    </p>

    <p>
        <input type="text"
               name="description"
               value="${manufacturer.description}"
               placeholder="Описание"
               required>
    </p>

    <button type="submit">Сохранить</button>
</form>

<form action="/manufacturers" method="get">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

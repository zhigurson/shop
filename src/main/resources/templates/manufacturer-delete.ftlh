<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Удаление производителя</title>
</head>
<body>

<#include "header.ftlh">

<h1>Вы уверены, что хотите удалить производителя «${manufacturer.name}»?</h1>

<form action="/manufacturers/delete" method="post">
    <input type="hidden" name="id" value="${manufacturer.id}">
    <button type="submit">Да, удалить</button>
</form>

<form action="/manufacturers" method="get">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

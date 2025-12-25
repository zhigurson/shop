<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Вход в корзину</title>
</head>
<body>

<#include "header.ftlh">

<h1>Введите email для перехода в корзину</h1>

<form action="/cart" method="post">
    <input type="email" name="email" placeholder="Email" required>
    <button type="submit">Перейти</button>
</form>

</body>
</html>

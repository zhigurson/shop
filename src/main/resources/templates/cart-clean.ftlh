<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Очистка корзины</title>
</head>
<body>

<#include "header.ftlh">

<h1>Подтверждение очистки корзины</h1>
<p>Вы уверены, что хотите очистить корзину с ID <b>${cart.id}</b>?</p>

<#if error??>
    <p style="color:red;">${error}</p>
</#if>

<form action="/cart/clean" method="post">
    <input type="text" name="id" placeholder="Введите ID корзины" required>
    <button type="submit">Да, очистить</button>
</form>

<form action="/cart" method="get">
    <button type="submit">Отмена</button>
</form>

</body>
</html>

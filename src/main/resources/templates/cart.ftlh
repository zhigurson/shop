<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Корзина</title>
</head>
<body>

<#include "header.ftlh">

<h1>Корзина</h1>
<h2>Это корзина клиента ${client.name}</h2>

<#if items?size == 0>
    <p>Корзина пуста</p>
<#else>
    <#list items as i>
        <form action="/cart/edit" method="post" style="display:inline">
            <span>${i.product.name}</span>

            <input type="hidden" name="id" value="${client.id}">
            <input type="hidden" name="productId" value="${i.product.id}">
            <input type="number" name="quantity" value="${i.quantity}" style="width:60px;">

            <button type="submit">Обновить</button>
        </form>

        <form action="/cart/delete" method="post" style="display:inline">
            <input type="hidden" name="id" value="${client.id}">
            <input type="hidden" name="productId" value="${i.product.id}">
            <button type="submit">Удалить</button>
        </form>
        <br>
    </#list>

    <hr>

    <a href="/cart/clean?id=${cart.id}"
       style="color:red; font-weight:bold;">
        Очистить корзину
    </a>
</#if>

</body>
</html>

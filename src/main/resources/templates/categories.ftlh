<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Категории</title>
</head>
<body>

<#include "header.ftlh">

<h1>Категории</h1>

<#if categories?size == 0>
    <p>Категорий нет</p>
<#else>
    <#list categories as c>
        <div>
            <a href="/categories/view?id=${c.id}">
                <b>${c.name}</b>
            </a> — ${c.description}

            <form action="/categories/delete" method="get" style="display:inline">
                <input type="hidden" name="id" value="${c.id}">
                <button type="submit">Удалить</button>
            </form>

            <form action="/categories/edit" method="get" style="display:inline">
                <input type="hidden" name="id" value="${c.id}">
                <button type="submit">Редактировать</button>
            </form>
        </div>
    </#list>
</#if>

</body>
</html>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Производители</title>
</head>
<body>

<#include "header.ftlh">

<h1>Список производителей</h1>

<#list manufacturers as m>
    <div style="margin-bottom:10px;">
        <a href="/manufacturers/view?id=${m.id}">
            <b>${m.name}</b>
        </a>
        — ${m.description}

        <form action="/manufacturers/delete" method="get" style="display:inline;">
            <input type="hidden" name="id" value="${m.id}">
            <button type="submit">Удалить</button>
        </form>

        <form action="/manufacturers/edit" method="get" style="display:inline;">
            <input type="hidden" name="id" value="${m.id}">
            <button type="submit">Редактировать</button>
        </form>
    </div>
</#list>

</body>
</html>

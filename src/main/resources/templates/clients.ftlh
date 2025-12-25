<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Покупатели</title>
</head>
<body>

<#include "header.ftlh">

<h1>Список покупателей</h1>

<#list clients as c>
    <div>
        <b>${c.name}</b> — ${c.email}
    </div>
</#list>

</body>
</html>

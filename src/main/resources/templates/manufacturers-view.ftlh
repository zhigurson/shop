<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Производитель</title>
</head>
<body>

<#include "header.ftlh">

<h1>${manufacturer.name}</h1>

<p>
    <b>Описание:</b> ${manufacturer.description}
</p>

<p>
    <a href="/manufacturers">← Назад к списку производителей</a>
</p>

</body>
</html>

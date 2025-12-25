<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Создание товара</title>
</head>
<body>

<#include "header.ftlh">

<h1>Создать товар</h1>

<form action="/products/create" method="post">

    <p>
        <input type="text"
               name="name"
               placeholder="Название товара"
               required>
    </p>

    <p>
        <input type="text"
               name="description"
               placeholder="Описание товара"
               required>
    </p>

    <p>
        <input type="number"
               name="price"
               placeholder="Цена"
               min="0"
               step="0.01"
               required>
    </p>

    <p>
        <label for="manufacturerId">Производитель:</label><br>
        <select name="manufacturerId" id="manufacturerId" required>
            <#list manufacturers as m>
                <option value="${m.id}">${m.name}</option>
            </#list>
        </select>
    </p>

    <button type="submit">Создать товар</button>
</form>

<hr>

<p>
    Не нашли нужного производителя?
    <a href="/manufacturers/create">Создать нового</a>
</p>

</body>
</html>

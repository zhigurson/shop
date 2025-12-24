<h1>Cart</h1>
<h2>Это корзина клиента ${client.name}</h2>

<#list items as i>
    <form action="/cart/update" method="post" style="margin-bottom:10px;">
        <span>${i.product.name}</span>

        <input type="hidden" name="itemId" value="${i.id}">
        <input type="hidden" name="clientId" value="${client.id}">

        <input type="number"
               name="quantity"
               value="${i.quantity}"
               style="width:60px;">

        <button type="submit">Обновить</button>
    </form>
</#list>

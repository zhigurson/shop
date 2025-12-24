<h1>Cart</h1>
<h2>Это корзина клиента ${client.name}</h2>

<#list items as i>
    <form action="/cart/edit" method="post" style="margin-bottom:10px;">
        <span>${i.product.name}</span>

        <input type="hidden" name="id" value="${client.id}">
        <input type="hidden" name="productId" value="${i.product.id}">

        <input type="number"
               name="quantity"
               value="${i.quantity}"
               style="width:60px;">

        <button type="submit">Обновить</button>
    </form>
</#list>

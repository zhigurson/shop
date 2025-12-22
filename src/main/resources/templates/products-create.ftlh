<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Create product</title>
 </head>
 <body>

 <h1>Create product</h1>
<form action="/products/create" method="post">
    <p><input type="text" name="name" placeholder="name"></p>
    <p><input type="text" name="description" placeholder="description"></p>
    <p><input type="number" name="price" placeholder="price"></p>

    <label>Choose a manufacturer</label>
    <select name="manufacturerId" id="manufacturerId">
        <#list manufacturers as m>
            <option value="${m.id}">${m.name}</option>
        </#list>
    </select>
    <br>
    <button type="submit">Create</button>
</form>

 </body>
 </html>

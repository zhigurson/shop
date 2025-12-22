<!DOCTYPE html>
 <html lang="en">
 <head>
     <meta charset="UTF-8">
     <title>Manufacturers</title>
 </head>
 <body>

 <h1>Manufacturers</h1>
   <#list manufacturers as m>
       <div>
           <b>${m.name}</b> — ${m.description}

           <form action="/manufacturers/delete" method="get" style="display:inline;">
               <input type="hidden" name="id" value="${m.id}">
               <button type="submit">Delete</button>
           </form>
             <form action="/manufacturers/edit" method="get" style="display:inline">
                       <input type="hidden" name="id" value="${m.id}">
                       <button type="submit">Edit</button>
                   </form>
       </div>
   </#list>



 </body>
 </html>

<!DOCTYPE html>
<html>
<head>
    <title>Catálogo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>

<div class="container">

    <h1>Catálogo de Productos</h1>

    <form action="catalogo" method="post">
        <input type="text" name="nombre" placeholder="Nombre del producto" required>
        <input type="text" name="categoria" placeholder="Categoría" required>
        <input type="number" name="precio" placeholder="Precio" required>
        <button type="submit">Guardar</button>
    </form>

</div>

</body>
</html>
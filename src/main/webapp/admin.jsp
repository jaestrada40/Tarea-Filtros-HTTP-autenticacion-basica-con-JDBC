<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="es">
<head>
    <title>ShopLite • Admin</title>
    <jsp:include page="views/fragments/styles.jsp" />
</head>
<body class="bg-light">

<!-- Header reutilizable -->
<jsp:include page="views/fragments/header.jsp" />

<section class="container my-5" style="max-width:720px;">
    <c:if test="${param.err=='1'}">
        <div class="alert alert-danger">Datos inválidos</div>
    </c:if>
    <div class="card shadow-sm">
        <div class="card-body p-4">
            <h3 class="mb-3">Nuevo producto</h3>

            <form method="post" action="${pageContext.request.contextPath}/admin" class="row g-3">
                <div class="col-12">
                    <label class="form-label">Nombre</label>
                    <input class="form-control" name="name" placeholder="Teclado 60%" required>
                </div>
                <div class="col-12">
                    <label class="form-label">Precio (Q)</label>
                    <input class="form-control" type="number" step="0.01" min="0.01" name="price" placeholder="59.99" required>
                </div>
                <div class="col-12">
                    <label class="form-label">Stock</label>
                    <input class="form-control" type="number" min="0" name="stock" placeholder="10" required>
                </div>
                <div class="col-12 d-flex gap-2">
                    <button class="btn btn-primary">Guardar</button>
                    <a class="btn btn-light" href="${pageContext.request.contextPath}/home">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</section>


<jsp:include page="views/fragments/footer.jsp" />

</body>
</html>

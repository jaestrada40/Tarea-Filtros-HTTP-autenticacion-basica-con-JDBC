<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="es">
<head>
    <title>ShopLite • ${isEdit ? 'Editar' : 'Nuevo'} Producto</title>
    <jsp:include page="../fragments/styles.jsp" />
</head>
<body class="bg-light">


<jsp:include page="../fragments/header.jsp" />

<section class="container my-5" style="max-width:720px;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">
            <i class="bi bi-box"></i> ${isEdit ? 'Editar' : 'Nuevo'} Producto
        </h2>
        <a href="${pageContext.request.contextPath}/app/products" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Volver
        </a>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-4">
            <form method="post" action="${pageContext.request.contextPath}/app/products/save" class="row g-3">
                <c:if test="${isEdit}">
                    <input type="hidden" name="id" value="${product.id}">
                </c:if>
                
                <div class="col-12">
                    <label class="form-label">
                        <i class="bi bi-tag"></i> Nombre del Producto
                    </label>
                    <input class="form-control" name="name" value="${product.name}" 
                           placeholder="Ej: Teclado 60%" required>
                    <div class="form-text">Ingresa un nombre descriptivo para el producto</div>
                </div>
                
                <div class="col-md-6">
                    <label class="form-label">
                        <i class="bi bi-currency-exchange"></i> Precio
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">Q</span>
                        <input class="form-control" type="number" step="0.01" min="0.01" 
                               name="price" value="${product.price}" placeholder="0.00" required>
                    </div>
                    <div class="form-text">Precio en Quetzales (mínimo Q0.01)</div>
                </div>
                
                <div class="col-md-6">
                    <label class="form-label">
                        <i class="bi bi-boxes"></i> Stock
                    </label>
                    <input class="form-control" type="number" min="0" 
                           name="stock" value="${product.stock}" placeholder="10" required>
                    <div class="form-text">Cantidad disponible en inventario</div>
                </div>
                
                <div class="col-12 d-flex gap-2 pt-3">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle"></i> ${isEdit ? 'Actualizar' : 'Guardar'}
                    </button>
                    <a href="${pageContext.request.contextPath}/app/products" class="btn btn-light">
                        <i class="bi bi-x-circle"></i> Cancelar
                    </a>
                </div>
            </form>
        </div>
    </div>
</section>


<jsp:include page="../fragments/footer.jsp" />

</body>
</html> 
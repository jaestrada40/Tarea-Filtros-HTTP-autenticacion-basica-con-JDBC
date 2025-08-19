<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="es">
<head>
    <title>ShopLite • Gestión de Productos</title>
    <jsp:include page="../fragments/styles.jsp" />
</head>
<body class="bg-light">


<jsp:include page="../fragments/header.jsp" />

<section class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">
            <i class="bi bi-box"></i> Gestión de Productos
        </h2>
        <a href="${pageContext.request.contextPath}/app/products/new" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> Nuevo Producto
        </a>
    </div>


    <c:if test="${param.success=='1'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle"></i> Producto guardado exitosamente
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${param.deleted=='1'}">
        <div class="alert alert-info alert-dismissible fade show" role="alert">
            <i class="bi bi-info-circle"></i> Producto eliminado exitosamente
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${param.err=='1'}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle"></i> Error al procesar la solicitud
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>


    <div class="card shadow-sm">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Precio</th>
                            <th>Stock</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="product" items="${products}">
                            <tr>
                                <td><span class="badge bg-secondary">${product.id}</span></td>
                                <td>
                                    <strong>${product.name}</strong>
                                </td>
                                <td>
                                    <span class="text-success fw-bold">Q ${product.price}</span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${product.stock > 10}">
                                            <span class="badge bg-success">${product.stock}</span>
                                        </c:when>
                                        <c:when test="${product.stock > 0}">
                                            <span class="badge bg-warning text-dark">${product.stock}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger">Sin stock</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="btn-group btn-group-sm" role="group">
                                        <a href="${pageContext.request.contextPath}/app/products/edit?id=${product.id}" 
                                           class="btn btn-outline-primary" title="Editar">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <button type="button" class="btn btn-outline-danger" 
                                                onclick="confirmDelete('${product.id}', '${product.name}')" title="Eliminar">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>


    <c:if test="${totalPages > 1}">
        <div class="d-flex justify-content-center mt-4">
            <nav aria-label="Navegación de páginas">
                <ul class="pagination">
                    <li class="page-item ${page == 1 ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/app/products?page=${page-1}">
                            <i class="bi bi-chevron-left"></i> Anterior
                        </a>
                    </li>
                    
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <li class="page-item ${page == i ? 'active' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/app/products?page=${i}">${i}</a>
                        </li>
                    </c:forEach>
                    
                    <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/app/products?page=${page+1}">
                            Siguiente <i class="bi bi-chevron-right"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
    </c:if>
</section>


<div class="modal fade" id="deleteModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirmar Eliminación</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>¿Estás seguro de que deseas eliminar el producto <strong id="productName"></strong>?</p>
                <p class="text-muted">Esta acción no se puede deshacer.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <form method="post" action="${pageContext.request.contextPath}/app/products/delete" style="display: inline;">
                    <input type="hidden" id="productId" name="id">
                    <button type="submit" class="btn btn-danger">Eliminar</button>
                </form>
            </div>
        </div>
    </div>
</div>


<jsp:include page="../fragments/footer.jsp" />

<script>
function confirmDelete(id, name) {
    document.getElementById('productId').value = id;
    document.getElementById('productName').textContent = name;
    new bootstrap.Modal(document.getElementById('deleteModal')).show();
}
</script>

</body>
</html> 
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="es">
<head>
    <title>ShopLite • Productos</title>
    <jsp:include page="views/fragments/styles.jsp" />
</head>
<body class="bg-light">


<jsp:include page="views/fragments/header.jsp" />

<section class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">
            <i class="bi bi-box"></i> Catálogo de Productos
        </h2>
        <c:if test="${sessionScope.role == 'ADMIN'}">
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/app/products" class="btn btn-outline-primary">
                    <i class="bi bi-gear"></i> Administrar
                </a>
            </div>
        </c:if>
    </div>


    <div class="row g-3">
        <c:forEach var="product" items="${products}">
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="bi bi-box"></i> ${product.name}
                        </h5>
                        <p class="text-success fw-bold fs-5">Q ${product.price}</p>
                        <p class="text-muted">
                            <i class="bi bi-boxes"></i> Stock: 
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
                        </p>
                    </div>
                    <c:if test="${sessionScope.role == 'ADMIN'}">
                        <div class="card-footer bg-transparent">
                            <div class="btn-group btn-group-sm w-100" role="group">
                                <a href="${pageContext.request.contextPath}/app/products/edit?id=${product.id}" 
                                   class="btn btn-outline-primary">
                                    <i class="bi bi-pencil"></i> Editar
                                </a>
                                <a href="${pageContext.request.contextPath}/app/products" class="btn btn-outline-secondary">
                                    <i class="bi bi-gear"></i> Administrar
                                </a>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </div>


    <c:if test="${totalPages > 1}">
        <div class="d-flex justify-content-center mt-4">
            <nav aria-label="Navegación de páginas">
                <ul class="pagination">
                    <li class="page-item ${page == 1 ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/home?page=${page-1}">
                            <i class="bi bi-chevron-left"></i> Anterior
                        </a>
                    </li>
                    
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <li class="page-item ${page == i ? 'active' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/home?page=${i}">${i}</a>
                        </li>
                    </c:forEach>
                    
                    <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/home?page=${page+1}">
                            Siguiente <i class="bi bi-chevron-right"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
    </c:if>
</section>


<jsp:include page="views/fragments/footer.jsp" />

</body>
</html>

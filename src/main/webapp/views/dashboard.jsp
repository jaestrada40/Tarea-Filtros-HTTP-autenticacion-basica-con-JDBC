<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="es">
<head>
    <title>ShopLite • Dashboard</title>
    <jsp:include page="fragments/styles.jsp" />
</head>
<body class="bg-light">

<jsp:include page="fragments/header.jsp" />

<section class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">
            <i class="bi bi-speedometer2"></i> Dashboard
        </h2>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <div class="display-4 text-primary mb-2">
                        <i class="bi bi-box"></i>
                    </div>
                    <h3 class="text-primary mb-1">${totalProducts}</h3>
                    <p class="text-muted mb-0">Total Productos</p>
                </div>
            </div>
        </div>
        
        <div class="col-md-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <div class="display-4 text-success mb-2">
                        <i class="bi bi-people"></i>
                    </div>
                    <h3 class="text-success mb-1">${totalUsers}</h3>
                    <p class="text-muted mb-0">Total Usuarios</p>
                </div>
            </div>
        </div>
        
        <div class="col-md-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <div class="display-4 text-warning mb-2">
                        <i class="bi bi-exclamation-triangle"></i>
                    </div>
                    <h3 class="text-warning mb-1">${lowStockProducts}</h3>
                    <p class="text-muted mb-0">Bajo Stock</p>
                </div>
            </div>
        </div>
        
  
        <div class="col-md-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <div class="display-4 text-info mb-2">
                        <i class="bi bi-person-check"></i>
                    </div>
                    <h3 class="text-info mb-1">${activeUsers}</h3>
                    <p class="text-muted mb-0">Usuarios Activos</p>
                </div>
            </div>
        </div>
    </div>


    <div class="row g-4">

        <div class="col-md-6">
            <div class="card shadow-sm h-100">
                <div class="card-header bg-white">
                    <h5 class="mb-0">
                        <i class="bi bi-clock-history"></i> Productos Recientes
                    </h5>
                </div>
                <div class="card-body p-0">
                    <div class="list-group list-group-flush">
                        <c:forEach var="product" items="${recentProducts}">
                            <div class="list-group-item d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1">${product.name}</h6>
                                    <small class="text-muted">
                                        <i class="bi bi-currency-exchange"></i> Q ${product.price}
                                    </small>
                                </div>
                                <div class="text-end">
                                    <br>
                                    <small class="text-muted">
                                        Stock: ${product.stock}
                                    </small>
                                </div>
                            </div>
                        </c:forEach>
                        <c:if test="${empty recentProducts}">
                            <div class="list-group-item text-center text-muted py-4">
                                <i class="bi bi-inbox display-6"></i>
                                <p class="mt-2">No hay productos registrados</p>
                            </div>
                        </c:if>
                    </div>
                </div>
                <div class="card-footer bg-white">
                    <a href="${pageContext.request.contextPath}/app/products" class="btn btn-sm btn-outline-primary">
                        Ver Todos <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>
        </div>
        

        <div class="col-md-6">
            <div class="card shadow-sm h-100">
                <div class="card-header bg-white">
                    <h5 class="mb-0">
                        <i class="bi bi-person-plus"></i> Usuarios Recientes
                    </h5>
                </div>
                <div class="card-body p-0">
                    <div class="list-group list-group-flush">
                        <c:forEach var="user" items="${recentUsers}">
                            <div class="list-group-item d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1">${user.username}</h6>
                                    <small class="text-muted">
                                        <i class="bi bi-shield"></i> ${user.role}
                                    </small>
                                </div>
                                <div class="text-end">
                                    <br>
                                    <c:choose>
                                        <c:when test="${user.active}">
                                            <span class="badge bg-success">
                                                <i class="bi bi-check-circle"></i> Activo
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">
                                                <i class="bi bi-x-circle"></i> Inactivo
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </c:forEach>
                        <c:if test="${empty recentUsers}">
                            <div class="list-group-item text-center text-muted py-4">
                                <i class="bi bi-people display-6"></i>
                                <p class="mt-2">No hay usuarios registrados</p>
                            </div>
                        </c:if>
                    </div>
                </div>
                <div class="card-footer bg-white">
                    <a href="${pageContext.request.contextPath}/app/users" class="btn btn-sm btn-outline-primary">
                        Ver Todos <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>


</section>


<jsp:include page="fragments/footer.jsp" />

</body>
</html> 
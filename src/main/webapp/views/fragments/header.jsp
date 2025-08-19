<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar navbar-expand-lg bg-white border-bottom">
    <div class="container">
        <a class="navbar-brand text-primary" href="${pageContext.request.contextPath}/home">
            <i class="bi bi-shop"></i> ShopLite
        </a>
        
        <div class="ms-auto d-flex gap-2">

            <c:if test="${sessionScope.auth == true}">

                <c:if test="${sessionScope.role == 'ADMIN'}">
                    <a class="btn btn-sm btn-outline-primary" href="${pageContext.request.contextPath}/dashboard">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                    <a class="btn btn-sm btn-outline-primary" href="${pageContext.request.contextPath}/app/users">
                        <i class="bi bi-people"></i> Usuarios
                    </a>
                    <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/app/products">
                        <i class="bi bi-box"></i> Productos
                    </a>
                </c:if>
                

                <c:if test="${sessionScope.role == 'USER'}">
                    <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/home">
                        <i class="bi bi-house"></i> Inicio
                    </a>
                </c:if>
                

                <form method="post" action="${pageContext.request.contextPath}/auth/logout" style="display: inline;">
                    <button class="btn btn-sm btn-outline-danger">
                        <i class="bi bi-box-arrow-right"></i> Cerrar sesión
                    </button>
                </form>
            </c:if>
            

            <c:if test="${sessionScope.auth != true}">
                <a class="btn btn-sm btn-outline-primary" href="${pageContext.request.contextPath}/login.jsp">
                    <i class="bi bi-box-arrow-in-right"></i> Iniciar sesión
                </a>
            </c:if>
        </div>
    </div>
</nav> 
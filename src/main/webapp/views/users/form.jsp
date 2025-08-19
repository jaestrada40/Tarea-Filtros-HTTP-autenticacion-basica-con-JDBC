<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="es">
<head>
    <title>ShopLite • ${isEdit ? 'Editar' : 'Nuevo'} Usuario</title>
    <jsp:include page="../fragments/styles.jsp" />
</head>
<body class="bg-light">


<jsp:include page="../fragments/header.jsp" />

<section class="container my-5" style="max-width:720px;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">
            <i class="bi bi-person"></i> ${isEdit ? 'Editar' : 'Nuevo'} Usuario
        </h2>
        <a href="${pageContext.request.contextPath}/app/users" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Volver
        </a>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-4">
            <form method="post" action="${pageContext.request.contextPath}/app/users/save" class="row g-3">
                <c:if test="${isEdit}">
                    <input type="hidden" name="id" value="${user.id}">
                </c:if>
                
                <div class="col-12">
                    <label class="form-label">
                        <i class="bi bi-person"></i> Nombre de Usuario
                    </label>
                    <input class="form-control" name="username" value="${user.username}" 
                           placeholder="Ej: juan.perez" required>
                    <div class="form-text">Nombre único para identificar al usuario</div>
                </div>
                
                <div class="col-12">
                    <label class="form-label">
                        <i class="bi bi-key"></i> Contraseña
                    </label>
                    <input class="form-control" type="password" name="password" 
                           value="${user.password}" placeholder="Contraseña segura" required>
                    <div class="form-text">
                        <c:if test="${isEdit}">
                            Deja en blanco para mantener la contraseña actual
                        </c:if>
                        <c:if test="${!isEdit}">
                            Mínimo 6 caracteres
                        </c:if>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <label class="form-label">
                        <i class="bi bi-shield"></i> Rol
                    </label>
                    <select class="form-select" name="role" required>
                        <option value="">Seleccionar rol</option>
                        <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>Usuario</option>
                        <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>Administrador</option>
                    </select>
                    <div class="form-text">Define los permisos del usuario</div>
                </div>
                
                <div class="col-md-6">
                    <label class="form-label">
                        <i class="bi bi-toggle-on"></i> Estado
                    </label>
                    <div class="form-check form-switch mt-2">
                        <input class="form-check-input" type="checkbox" name="active" 
                               ${user.active ? 'checked' : ''} id="activeSwitch">
                        <label class="form-check-label" for="activeSwitch">
                            Usuario activo
                        </label>
                    </div>
                    <div class="form-text">Los usuarios inactivos no pueden iniciar sesión</div>
                </div>
                
                <div class="col-12 d-flex gap-2 pt-3">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle"></i> ${isEdit ? 'Actualizar' : 'Guardar'}
                    </button>
                    <a href="${pageContext.request.contextPath}/app/users" class="btn btn-light">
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
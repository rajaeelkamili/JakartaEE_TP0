<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<style>
    .field-error { color: #dc3545; font-size: 0.85em; margin-top: 4px; }
</style>

<c:choose>
    <c:when test="${user.id != null}">
        <h2>Modifier l'Utilisateur</h2>
        <form action="<%= request.getContextPath() %>/update-user" method="post">
        <input type="hidden" name="id" value="${user.id}" />
    </c:when>
    <c:otherwise>
        <h2>Ajouter un Utilisateur</h2>
        <form action="<%= request.getContextPath() %>/create-user" method="post">
    </c:otherwise>
</c:choose>

<c:if test="${not empty errors}">
    <div class="alert alert-danger"><strong>Veuillez corriger les erreurs ci-dessous.</strong></div>
</c:if>

<div class="form-row">
    <div class="form-group col-md-6">
        <label>Prénom <span class="text-danger">*</span></label>
        <input type="text" name="firstName"
               class="form-control ${not empty errors.firstName ? 'is-invalid' : ''}"
               value="<c:out value='${user.firstName}'/>" required>
        <c:if test="${not empty errors.firstName}">
            <div class="field-error">⚠ <c:out value="${errors.firstName}"/></div>
        </c:if>
    </div>
    <div class="form-group col-md-6">
        <label>Nom <span class="text-danger">*</span></label>
        <input type="text" name="lastName"
               class="form-control ${not empty errors.lastName ? 'is-invalid' : ''}"
               value="<c:out value='${user.lastName}'/>" required>
        <c:if test="${not empty errors.lastName}">
            <div class="field-error">⚠ <c:out value="${errors.lastName}"/></div>
        </c:if>
    </div>
</div>

<div class="form-group">
    <label>Email <span class="text-danger">*</span></label>
    <input type="email" name="email"
           class="form-control ${not empty errors.email ? 'is-invalid' : ''}"
           value="<c:out value='${user.email}'/>" required>
    <c:if test="${not empty errors.email}">
        <div class="field-error">⚠ <c:out value="${errors.email}"/></div>
    </c:if>
</div>

<div class="form-group">
    <label>Mot de passe <c:if test="${user.id == null}"><span class="text-danger">*</span></c:if></label>
    <input type="password" name="password" class="form-control"
           <c:if test="${user.id == null}">required minlength="6"</c:if>>
    <c:if test="${user.id != null}">
        <small class="text-muted">Laissez vide pour conserver le mot de passe actuel.</small>
    </c:if>
</div>

<div class="form-group">
    <label>Rôle</label>
    <select name="role" class="form-control">
        <option value="USER" <c:if test="${user.role == 'USER' || user.role == null}">selected</c:if>>Utilisateur</option>
        <option value="ADMIN" <c:if test="${user.role == 'ADMIN'}">selected</c:if>>Administrateur</option>
    </select>
</div>

<button type="submit" class="btn btn-primary">Enregistrer</button>
<a href="<%= request.getContextPath() %>/users" class="btn btn-secondary">Annuler</a>
</form>

<%@ include file="footer.jsp" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<style>
    .field-error { color: #dc3545; font-size: 0.85em; margin-top: 4px; }
    .is-invalid { border-color: #dc3545; }
</style>

<c:choose>
    <c:when test="${category.id != null}">
        <h2>Modifier la Catégorie</h2>
        <form action="<%= request.getContextPath() %>/update-category" method="post">
        <input type="hidden" name="id" value="<c:out value='${category.id}' />" />
    </c:when>
    <c:otherwise>
        <h2>Ajouter une Catégorie</h2>
        <form action="<%= request.getContextPath() %>/create-category" method="post">
    </c:otherwise>
</c:choose>

<div class="form-group">
    <label for="name">Nom <span class="text-danger">*</span></label>
    <input type="text" id="name" name="name"
           class="form-control ${not empty errors.name ? 'is-invalid' : ''}"
           value="<c:out value='${category.name}' />" required>
    <c:if test="${not empty errors.name}">
        <div class="field-error">⚠ <c:out value="${errors.name}" /></div>
    </c:if>
</div>

<div class="form-group">
    <label for="description">Description</label>
    <textarea id="description" name="description"
              class="form-control ${not empty errors.description ? 'is-invalid' : ''}"
              rows="3"><c:out value='${category.description}' /></textarea>
    <c:if test="${not empty errors.description}">
        <div class="field-error">⚠ <c:out value="${errors.description}" /></div>
    </c:if>
</div>

<button type="submit" class="btn btn-primary">Enregistrer</button>
<a href="<%= request.getContextPath() %>/categories" class="btn btn-secondary">Annuler</a>
</form>

<%@ include file="footer.jsp" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<style>
    .field-error { color: #dc3545; font-size: 0.85em; margin-top: 4px; }
</style>

<c:choose>
    <c:when test="${product.id != null}">
        <h2>Modifier le Produit</h2>
        <form action="<%= request.getContextPath() %>/update-product" method="post">
        <input type="hidden" name="id" value="${product.id}" />
    </c:when>
    <c:otherwise>
        <h2>Ajouter un Produit</h2>
        <form action="<%= request.getContextPath() %>/create-product" method="post">
    </c:otherwise>
</c:choose>

<c:if test="${not empty errors}">
    <div class="alert alert-danger"><strong>Veuillez corriger les erreurs ci-dessous.</strong></div>
</c:if>

<div class="form-group">
    <label>Nom du produit <span class="text-danger">*</span></label>
    <input type="text" name="name" class="form-control ${not empty errors.name ? 'is-invalid' : ''}"
           value="<c:out value='${product.name}'/>" required>
    <c:if test="${not empty errors.name}">
        <div class="field-error">⚠ <c:out value="${errors.name}"/></div>
    </c:if>
</div>

<div class="form-group">
    <label>Description</label>
    <textarea name="description" rows="3" class="form-control"><c:out value='${product.description}'/></textarea>
</div>

<div class="form-row">
    <div class="form-group col-md-6">
        <label>Prix (€) <span class="text-danger">*</span></label>
        <input type="number" step="0.01" min="0.01" name="price"
               class="form-control ${not empty errors.price ? 'is-invalid' : ''}"
               value="<c:out value='${product.price}'/>" required>
        <c:if test="${not empty errors.price}">
            <div class="field-error">⚠ <c:out value="${errors.price}"/></div>
        </c:if>
    </div>
    <div class="form-group col-md-6">
        <label>Quantité en stock <span class="text-danger">*</span></label>
        <input type="number" min="0" name="stockQuantity"
               class="form-control ${not empty errors.stockQuantity ? 'is-invalid' : ''}"
               value="<c:out value='${product.stockQuantity}'/>" required>
        <c:if test="${not empty errors.stockQuantity}">
            <div class="field-error">⚠ <c:out value="${errors.stockQuantity}"/></div>
        </c:if>
    </div>
</div>

<div class="form-group">
    <label>SKU (code unique) <span class="text-danger">*</span></label>
    <input type="text" name="sku" class="form-control ${not empty errors.sku ? 'is-invalid' : ''}"
           value="<c:out value='${product.sku}'/>" required>
    <c:if test="${not empty errors.sku}">
        <div class="field-error">⚠ <c:out value="${errors.sku}"/></div>
    </c:if>
    <small class="text-muted">Le SKU doit être unique pour chaque produit.</small>
</div>

<div class="form-group">
    <label>Catégorie</label>
    <select name="categoryId" class="form-control">
        <option value="">-- Aucune catégorie --</option>
        <c:forEach var="cat" items="${categories}">
            <option value="${cat.id}" <c:if test="${product.category.id == cat.id}">selected</c:if>>
                <c:out value="${cat.name}"/>
            </option>
        </c:forEach>
    </select>
</div>

<button type="submit" class="btn btn-primary">Enregistrer</button>
<a href="<%= request.getContextPath() %>/products" class="btn btn-secondary">Annuler</a>
</form>

<%@ include file="footer.jsp" %>

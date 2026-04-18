<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<h2>Liste des Produits</h2>
<hr>

<div class="row mb-3">
    <div class="col-md-6">
        <a href="<%= request.getContextPath() %>/product-form" class="btn btn-success">+ Ajouter un Produit</a>
    </div>
    <div class="col-md-6">
        <form action="<%= request.getContextPath() %>/products" method="get" class="form-inline float-right">
            <input type="text" class="form-control mr-2" name="keyword" placeholder="Rechercher..." value="${keyword}">
            <button type="submit" class="btn btn-primary">Rechercher</button>
            <c:if test="${not empty keyword}">
                <a href="<%= request.getContextPath() %>/products" class="btn btn-secondary ml-2">✕</a>
            </c:if>
        </form>
    </div>
</div>

<c:if test="${not empty keyword}">
    <div class="alert alert-info">Résultats pour : <strong><c:out value="${keyword}"/></strong></div>
</c:if>

<c:choose>
    <c:when test="${empty products}">
        <div class="alert alert-warning">Aucun produit trouvé.</div>
    </c:when>
    <c:otherwise>
        <table class="table table-bordered table-hover">
            <thead class="thead-dark">
                <tr>
                    <th>ID</th><th>Nom</th><th>Catégorie</th><th>Prix</th><th>Stock</th><th>SKU</th><th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td>${product.id}</td>
                        <td><c:out value="${product.name}"/></td>
                        <td>
                            <c:choose>
                                <c:when test="${product.category != null}">
                                    <span class="badge badge-secondary"><c:out value="${product.category.name}"/></span>
                                </c:when>
                                <c:otherwise><span class="text-muted">—</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td><c:out value="${product.price}"/> €</td>
                        <td>
                            <c:choose>
                                <c:when test="${product.stockQuantity == 0}">
                                    <span class="badge badge-danger">${product.stockQuantity}</span>
                                </c:when>
                                <c:when test="${product.stockQuantity < 5}">
                                    <span class="badge badge-warning">${product.stockQuantity}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-success">${product.stockQuantity}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td><c:out value="${product.sku}"/></td>
                        <td>
                            <a href="<%= request.getContextPath() %>/product-form?action=edit&id=${product.id}"
                               class="btn btn-primary btn-sm">Modifier</a>
                            &nbsp;
                            <a href="<%= request.getContextPath() %>/delete-product?id=${product.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer ce produit ?')">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>

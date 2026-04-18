<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jsp" %>

<h2>Liste des Catégories</h2>
<hr>

<div class="mb-3">
    <a href="<%= request.getContextPath() %>/category-form" class="btn btn-success">+ Ajouter une Catégorie</a>
</div>

<c:choose>
    <c:when test="${empty categories}">
        <div class="alert alert-info">Aucune catégorie trouvée.</div>
    </c:when>
    <c:otherwise>
        <table class="table table-bordered table-hover">
            <thead class="thead-dark">
                <tr>
                    <th>ID</th>
                    <th>Nom</th>
                    <th>Description</th>
                    <th>Nb Produits</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="cat" items="${categories}">
                    <tr>
                        <td><c:out value="${cat.id}" /></td>
                        <td><strong><c:out value="${cat.name}" /></strong></td>
                        <td><c:out value="${cat.description}" /></td>
                        <td>
                            <span class="badge badge-info">${fn:length(cat.products)}</span>
                        </td>
                        <td>
                            <a href="<%= request.getContextPath() %>/category-form?action=edit&id=<c:out value='${cat.id}'/>"
                               class="btn btn-primary btn-sm">Modifier</a>
                            &nbsp;
                            <a href="<%= request.getContextPath() %>/delete-category?id=<c:out value='${cat.id}'/>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer cette catégorie ?')">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>

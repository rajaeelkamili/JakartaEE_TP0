<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<h2>Liste des Utilisateurs</h2>
<hr>

<div class="mb-3">
    <a href="<%= request.getContextPath() %>/user-form" class="btn btn-success">+ Ajouter un Utilisateur</a>
</div>

<c:choose>
    <c:when test="${empty users}">
        <div class="alert alert-info">Aucun utilisateur trouvé.</div>
    </c:when>
    <c:otherwise>
        <table class="table table-bordered table-hover">
            <thead class="thead-dark">
                <tr>
                    <th>ID</th><th>Prénom</th><th>Nom</th><th>Email</th><th>Rôle</th><th>Date création</th><th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td>${user.id}</td>
                        <td><c:out value="${user.firstName}"/></td>
                        <td><c:out value="${user.lastName}"/></td>
                        <td><c:out value="${user.email}"/></td>
                        <td>
                            <c:choose>
                                <c:when test="${user.role == 'ADMIN'}">
                                    <span class="badge badge-warning">ADMIN</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-secondary">USER</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td><c:out value="${user.createdAt}"/></td>
                        <td>
                            <a href="<%= request.getContextPath() %>/user-form?action=edit&id=${user.id}"
                               class="btn btn-primary btn-sm">Modifier</a>
                            &nbsp;
                            <a href="<%= request.getContextPath() %>/delete-user?id=${user.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer cet utilisateur ?')">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>

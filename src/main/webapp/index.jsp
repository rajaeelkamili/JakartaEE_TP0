<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="jumbotron">
    <h1 class="display-5">Bienvenue, <c:out value="${sessionScope.loggedUser.firstName}"/> ! 👋</h1>
    <p class="lead">Application de Gestion d'Inventaire — Jakarta EE + Hibernate + DAO Générique</p>
    <hr class="my-4">

    <div class="row">
        <div class="col-md-4">
            <div class="card mb-4 border-primary">
                <div class="card-header bg-primary text-white"><strong>📦 Produits</strong></div>
                <div class="card-body">
                    <p class="card-text">Gérez l'inventaire des produits avec catégories.</p>
                    <a href="<%= request.getContextPath() %>/products" class="btn btn-primary btn-sm">Voir les Produits</a>
                    <a href="<%= request.getContextPath() %>/product-form" class="btn btn-outline-primary btn-sm">+ Ajouter</a>
                </div>
            </div>
        </div>
        <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
            <div class="col-md-4">
                <div class="card mb-4 border-success">
                    <div class="card-header bg-success text-white"><strong>👥 Utilisateurs</strong></div>
                    <div class="card-body">
                        <p class="card-text">Gérez les utilisateurs et leurs rôles.</p>
                        <a href="<%= request.getContextPath() %>/users" class="btn btn-success btn-sm">Voir les Utilisateurs</a>
                        <a href="<%= request.getContextPath() %>/user-form" class="btn btn-outline-success btn-sm">+ Ajouter</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card mb-4 border-warning">
                    <div class="card-header bg-warning"><strong>🗂 Catégories</strong></div>
                    <div class="card-body">
                        <p class="card-text">Organisez vos produits par catégories.</p>
                        <a href="<%= request.getContextPath() %>/categories" class="btn btn-warning btn-sm">Voir les Catégories</a>
                        <a href="<%= request.getContextPath() %>/category-form" class="btn btn-outline-warning btn-sm">+ Ajouter</a>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <c:if test="${sessionScope.loggedUser.role != 'ADMIN'}">
        <div class="alert alert-info mt-3">
            <strong>ℹ Info :</strong> Vous êtes connecté en tant qu'utilisateur standard.
            La gestion des utilisateurs et des catégories est réservée aux administrateurs.
        </div>
    </c:if>
</div>

<%@ include file="footer.jsp" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion d'Inventaire</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
<header>
    <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/">🏪 Inventaire</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mr-auto">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="productDrop" role="button" data-toggle="dropdown">Produits</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="<%= request.getContextPath() %>/products">Liste des Produits</a>
                            <a class="dropdown-item" href="<%= request.getContextPath() %>/product-form">Ajouter un Produit</a>
                        </div>
                    </li>
                    <%-- Menu admin uniquement --%>
                    <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="userDrop" role="button" data-toggle="dropdown">Utilisateurs</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="<%= request.getContextPath() %>/users">Liste des Utilisateurs</a>
                                <a class="dropdown-item" href="<%= request.getContextPath() %>/user-form">Ajouter un Utilisateur</a>
                            </div>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="catDrop" role="button" data-toggle="dropdown">Catégories</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="<%= request.getContextPath() %>/categories">Liste des Catégories</a>
                                <a class="dropdown-item" href="<%= request.getContextPath() %>/category-form">Ajouter une Catégorie</a>
                            </div>
                        </li>
                    </c:if>
                </ul>
                <ul class="navbar-nav ml-auto">
                    <c:choose>
                        <c:when test="${sessionScope.loggedUser != null}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="userMenuDrop" role="button" data-toggle="dropdown">
                                    👤 ${sessionScope.loggedUser.firstName}
                                    <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
                                        <span class="badge badge-warning">ADMIN</span>
                                    </c:if>
                                </a>
                                <div class="dropdown-menu dropdown-menu-right">
                                    <a class="dropdown-item text-danger" href="<%= request.getContextPath() %>/logout">Se déconnecter</a>
                                </div>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link" href="<%= request.getContextPath() %>/login">Se connecter</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>
</header>
<div class="container mt-4">

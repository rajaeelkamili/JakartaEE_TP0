<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inscription — Gestion d'Inventaire</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .register-card {
            max-width: 480px;
            margin: 60px auto;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        .register-header {
            background: #343a40;
            color: white;
            border-radius: 12px 12px 0 0;
            padding: 24px;
            text-align: center;
        }
        .field-error { color: #dc3545; font-size: 0.85em; margin-top: 4px; }
    </style>
</head>
<body>
<div class="card register-card">
    <div class="register-header">
        <h3>🏪 Créer un compte</h3>
    </div>
    <div class="card-body p-4">

        <c:if test="${not empty error}">
            <div class="alert alert-danger"><c:out value="${error}" /></div>
        </c:if>

        <form action="<%= request.getContextPath() %>/register" method="post">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Prénom <span class="text-danger">*</span></label>
                    <input type="text" class="form-control ${not empty errors.firstName ? 'is-invalid' : ''}"
                           name="firstName" required>
                    <c:if test="${not empty errors.firstName}">
                        <div class="field-error"><c:out value="${errors.firstName}" /></div>
                    </c:if>
                </div>
                <div class="form-group col-md-6">
                    <label>Nom <span class="text-danger">*</span></label>
                    <input type="text" class="form-control ${not empty errors.lastName ? 'is-invalid' : ''}"
                           name="lastName" required>
                    <c:if test="${not empty errors.lastName}">
                        <div class="field-error"><c:out value="${errors.lastName}" /></div>
                    </c:if>
                </div>
            </div>
            <div class="form-group">
                <label>Email <span class="text-danger">*</span></label>
                <input type="email" class="form-control ${not empty errors.email ? 'is-invalid' : ''}"
                       name="email" required>
                <c:if test="${not empty errors.email}">
                    <div class="field-error"><c:out value="${errors.email}" /></div>
                </c:if>
            </div>
            <div class="form-group">
                <label>Mot de passe <span class="text-danger">*</span></label>
                <input type="password" class="form-control" name="password" minlength="6" required>
                <small class="text-muted">Minimum 6 caractères</small>
            </div>
            <div class="form-group">
                <label>Confirmer le mot de passe <span class="text-danger">*</span></label>
                <input type="password" class="form-control" name="confirmPassword" required>
            </div>
            <button type="submit" class="btn btn-dark btn-block mt-2">Créer mon compte</button>
        </form>

        <hr>
        <div class="text-center">
            <small>Déjà un compte ?
                <a href="<%= request.getContextPath() %>/login">Se connecter</a>
            </small>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>
</html>

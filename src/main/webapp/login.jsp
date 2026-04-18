<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Connexion — Gestion d'Inventaire</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .login-card {
            max-width: 420px;
            margin: 80px auto;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        .login-header {
            background: #343a40;
            color: white;
            border-radius: 12px 12px 0 0;
            padding: 24px;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="card login-card">
    <div class="login-header">
        <h3>🏪 Gestion d'Inventaire</h3>
        <p class="mb-0 text-muted">Connectez-vous pour continuer</p>
    </div>
    <div class="card-body p-4">

        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <strong>Erreur :</strong> <c:out value="${error}" />
            </div>
        </c:if>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <div class="form-group">
                <label for="email">Adresse email</label>
                <input type="email" class="form-control" id="email" name="email"
                       value="<c:out value='${emailValue}' />"
                       placeholder="exemple@email.com" required autofocus>
            </div>
            <div class="form-group">
                <label for="password">Mot de passe</label>
                <input type="password" class="form-control" id="password" name="password"
                       placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-dark btn-block mt-3">Se connecter</button>
        </form>

        <hr>
        <div class="text-center">
            <small>Pas encore de compte ?
                <a href="<%= request.getContextPath() %>/register">S'inscrire</a>
            </small>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>
</html>

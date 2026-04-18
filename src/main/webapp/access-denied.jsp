<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="text-center py-5">
    <div style="font-size: 5rem;">🚫</div>
    <h2 class="text-danger mt-3">Accès refusé</h2>
    <p class="lead text-muted">Vous n'avez pas les droits nécessaires pour accéder à cette page.</p>
    <p class="text-muted">Cette section est réservée aux administrateurs.</p>
    <a href="<%= request.getContextPath() %>/" class="btn btn-dark mt-3">Retour à l'accueil</a>
</div>

<%@ include file="footer.jsp" %>

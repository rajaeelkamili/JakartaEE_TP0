<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<%@ include file="header.jsp" %>

<div class="alert alert-danger">
    <h3><strong>Erreur</strong></h3>
    <p>Une erreur s'est produite. Veuillez réessayer plus tard ou contacter l'administrateur.</p>
    <c:if test="${not empty pageContext.exception}">
        <hr>
        <small class="text-muted">Détail : <c:out value="${pageContext.exception.message}" /></small>
    </c:if>
</div>

<a href="<%= request.getContextPath() %>/" class="btn btn-primary">Retour à l'accueil</a>

<%@ include file="footer.jsp" %>

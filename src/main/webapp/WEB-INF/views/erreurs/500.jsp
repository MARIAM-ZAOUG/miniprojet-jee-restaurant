<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />
<div style="text-align: center; padding: 40px;">
    <h1 style="font-size: 48px; color: #c0392b;">500</h1>
    <h2>Erreur interne du serveur</h2>
    <p>Une erreur technique inattendue s'est produite. Veuillez réessayer ultérieurement.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">Retour à l'accueil</a>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />TT6
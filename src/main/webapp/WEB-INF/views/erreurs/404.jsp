<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />
<div style="text-align: center; padding: 40px;">
    <h1 style="font-size: 48px; color: #c0392b;">404</h1>
    <h2>Page introuvable</h2>
    <p>La page que vous demandez n'existe pas ou a été déplacée.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">Retour à l'accueil</a>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
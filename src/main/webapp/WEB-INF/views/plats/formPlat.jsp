<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<div class="page-header">
    <div>
        <h2>
            <c:choose>
                <c:when test="${plat.id > 0}">Modifier le plat</c:when>
                <c:otherwise>Ajouter un plat</c:otherwise>
            </c:choose>
        </h2>
    </div>
    <a href="${pageContext.request.contextPath}/plats" class="btn btn-outline">Retour à la liste</a>
</div>

<c:if test="${not empty errorMessage}">
    <div class="alert alert-error">
        <c:out value="${errorMessage}" />
    </div>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/plats" class="form-card">
    <c:if test="${plat.id > 0}">
        <input type="hidden" name="id" value="${plat.id}" />
    </c:if>

    <div class="form-group">
        <label for="nom">Nom du plat *</label>
        <input type="text" id="nom" name="nom" required
               value="<c:out value='${plat.nom}' />" />
    </div>

    <div class="form-group">
        <label for="categorie">Catégorie *</label>
        <select id="categorie" name="categorie" required>
            <option value="">-- Choisir une catégorie --</option>
            <option value="ENTREE" ${plat.categorie == 'ENTREE' ? 'selected' : ''}>Entrée</option>
            <option value="PLAT" ${plat.categorie == 'PLAT' ? 'selected' : ''}>Plat principal</option>
            <option value="DESSERT" ${plat.categorie == 'DESSERT' ? 'selected' : ''}>Dessert</option>
            <option value="BOISSON" ${plat.categorie == 'BOISSON' ? 'selected' : ''}>Boisson</option>
        </select>
    </div>

    <div class="form-group">
        <label for="prix">Prix (DH) *</label>
        <input type="number" step="0.01" min="0" id="prix" name="prix" required
               value="${plat.prix}" />
    </div>

    <div class="form-group form-check">
        <input type="checkbox" id="disponible" name="disponible" ${plat.disponible ? 'checked' : ''} />
        <label for="disponible">Plat disponible</label>
    </div>

    <div class="form-actions">
        <button type="submit" class="btn btn-primary">Enregistrer</button>
        <a href="${pageContext.request.contextPath}/plats" class="btn btn-secondary">Annuler</a>
    </div>
</form>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
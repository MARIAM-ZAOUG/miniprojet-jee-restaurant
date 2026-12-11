<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<div class="page-header">
    <div class="page-header-left">
        <div class="page-icon">
            <i class="fa-solid fa-chair"></i>
        </div>
        <div>
            <h2>${empty table ? 'Ajouter une table' : 'Modifier la table'}</h2>
            <p>${empty table ? 'Créer une nouvelle table dans la salle du restaurant' : 'Mettre à jour les informations de la table sélectionnée'}</p>
        </div>
    </div>
</div>

<c:if test="${not empty errorMessage}">
    <div class="alert-error">${errorMessage}</div>
</c:if>

<div class="form-card">
    <form action="${pageContext.request.contextPath}/tables" method="post">
        <c:if test="${not empty table}">
            <input type="hidden" name="id" value="${table.id}" />
        </c:if>

        <div class="form-group">
            <label for="numero">Numéro de la table</label>
            <input type="number" id="numero" name="numero" value="${table.numero}" placeholder="Ex: 5" required min="1" />
        </div>

        <div class="form-group">
            <label for="capacite">Capacité (nombre de places)</label>
            <input type="number" id="capacite" name="capacite" value="${table.capacite}" placeholder="Ex: 4" required min="1" />
        </div>

        <div class="form-group">
            <label for="statut">Statut</label>
            <select id="statut" name="statut">
                <option value="LIBRE" ${table.statut == 'LIBRE' ? 'selected' : ''}>LIBRE</option>
                <option value="OCCUPEE" ${table.statut == 'OCCUPEE' ? 'selected' : ''}>OCCUPÉE</option>
            </select>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-primary">
                <i class="fa-solid fa-check"></i> Enregistrer
            </button>
            <a href="${pageContext.request.contextPath}/tables" class="btn-secondary">
                Annuler
            </a>
        </div>
    </form>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
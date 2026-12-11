<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<div style="display: flex; justify-content: space-between; align-items: center;">
    <h1>Gestion des Commandes</h1>
    <a href="${pageContext.request.contextPath}/commandes?action=new" class="btn btn-success">+ Nouvelle Commande</a>
</div>

<form method="get" action="${pageContext.request.contextPath}/commandes" style="display: flex; gap: 10px; align-items: flex-end; margin-bottom: 20px;">
    <div>
        <label for="numeroTable">N° Table :</label>
        <input type="number" id="numeroTable" name="numeroTable" value="${filtreTable}" placeholder="Ex: 2" style="width: 140px;" />
    </div>
    <div>
        <label for="statut">Statut :</label>
        <select id="statut" name="statut" style="width: 180px;">
            <option value="">-- Tous les statuts --</option>
            <option value="EN_COURS" ${filtreStatut == 'EN_COURS' ? 'selected' : ''}>En cours</option>
            <option value="PAYEE" ${filtreStatut == 'PAYEE' ? 'selected' : ''}>Payée</option>
            <option value="ANNULEE" ${filtreStatut == 'ANNULEE' ? 'selected' : ''}>Annulée</option>
        </select>
    </div>
    <button type="submit" class="btn btn-primary">Filtrer</button>
    <a href="${pageContext.request.contextPath}/commandes" class="btn btn-warning">Réinitialiser</a>
</form>

<table>
    <thead>
        <tr>
            <th>N°</th>
            <th>Date</th>
            <th>Table</th>
            <th>Serveur</th>
            <th>Total (calculé)</th>
            <th>Statut</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="cmd" items="${commandes}">
            <tr>
                <td>#${cmd.id}</td>
                <td>${cmd.dateCommande}</td>
                <td>Table ${cmd.numeroTable}</td>
                <td>${cmd.nomServeur}</td>
                <td><strong>${cmd.total} DH</strong></td>
                <td>
                    <c:choose>
                        <c:when test="${cmd.statut == 'EN_COURS'}"><span class="badge badge-cours">EN COURS</span></c:when>
                        <c:when test="${cmd.statut == 'PAYEE'}"><span class="badge badge-payee">PAYÉE</span></c:when>
                        <c:otherwise><span class="badge badge-annulee">ANNULÉE</span></c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <a href="${pageContext.request.contextPath}/commandes?action=detail&id=${cmd.id}" class="btn btn-primary">Gérer / Détails</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty commandes}">
            <tr>
                <td colspan="7" style="text-align: center;">Aucune commande trouvée.</td>
            </tr>
        </c:if>
    </tbody>
</table>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
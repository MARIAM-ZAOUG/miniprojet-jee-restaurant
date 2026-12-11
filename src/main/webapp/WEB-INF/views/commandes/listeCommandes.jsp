<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<style>
    .rs-page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 16px;
        margin-bottom: 22px;
    }
    .rs-title-group {
        display: flex;
        align-items: center;
        gap: 14px;
    }
    .rs-icon-box {
        width: 48px;
        height: 48px;
        border-radius: 12px;
        background: rgba(234, 88, 12, 0.12);
        color: #ea580c;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.4rem;
    }
    .rs-title-group h1 {
        margin: 0;
        font-size: 1.5rem;
        font-weight: 700;
        color: var(--text-main, #1e293b);
    }
    .rs-title-group p {
        margin: 2px 0 0;
        font-size: 0.88rem;
        color: var(--text-muted, #64748b);
    }
    .rs-filter-card {
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #e2e8f0);
        border-radius: 14px;
        padding: 16px 20px;
        margin-bottom: 22px;
        box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
    }
    .rs-filter-form {
        display: flex;
        flex-wrap: wrap;
        gap: 14px;
        align-items: flex-end;
        margin: 0;
    }
    .rs-filter-group {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }
    .rs-filter-group label {
        font-size: 0.82rem;
        font-weight: 600;
        color: var(--text-muted, #64748b);
        margin: 0;
    }
    .rs-filter-group input,
    .rs-filter-group select {
        height: 40px;
        padding: 0 12px;
        border-radius: 10px;
        border: 1px solid var(--border-color, #cbd5e1);
        background: var(--bg-body, #f8fafc);
        color: var(--text-main, #1e293b);
        font-size: 0.9rem;
        margin: 0;
    }
    .rs-filter-group input:focus,
    .rs-filter-group select:focus {
        outline: none;
        border-color: #ea580c;
        box-shadow: 0 0 0 3px rgba(234, 88, 12, 0.14);
    }
    .rs-filter-actions {
        display: flex;
        gap: 10px;
        align-items: center;
    }
    .rs-btn-reset {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        height: 40px;
        padding: 0 16px;
        border-radius: 10px;
        background: #f1f5f9;
        color: #475569;
        font-weight: 600;
        font-size: 0.88rem;
        text-decoration: none;
        border: 1px solid #e2e8f0;
        transition: background 0.15s ease;
    }
    .rs-btn-reset:hover {
        background: #e2e8f0;
        color: #1e293b;
    }
    .rs-table-card {
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #cbd5e1);
        border-radius: 14px;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(15, 23, 42, 0.04);
    }
    .rs-table-card table {
        width: 100%;
        border-collapse: collapse;
        margin: 0;
        border: none;
        box-shadow: none;
    }
    .rs-table-card thead th {
        background: var(--bg-body, #f8fafc);
        border-bottom: 1px solid var(--border-color, #e2e8f0);
        padding: 13px 16px;
        text-align: left;
    }
    .rs-table-card tbody td {
        padding: 13px 16px;
        border-bottom: 1px solid var(--border-color, #f1f5f9);
    }
    .rs-table-card tbody tr:last-child td {
        border-bottom: none;
    }
    .rs-table-card tbody tr:hover {
        background: rgba(234, 88, 12, 0.03);
    }
    .rs-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        border-radius: 999px;
        font-size: 0.75rem;
        font-weight: 700;
        letter-spacing: 0.3px;
    }
    .rs-badge::before {
        content: "";
        width: 6px;
        height: 6px;
        border-radius: 50%;
        background: currentColor;
    }
    .rs-badge-cours {
        background: #fef3c7;
        color: #d97706;
    }
    .rs-badge-payee {
        background: #dcfce7;
        color: #16a34a;
    }
    .rs-badge-annulee {
        background: #fee2e2;
        color: #dc2626;
    }
    .rs-empty-state {
        text-align: center;
        padding: 32px 16px;
        color: var(--text-muted, #64748b);
        font-weight: 500;
    }
</style>

<div class="rs-page-header">
    <div class="rs-title-group">
        <div class="rs-icon-box">🧾</div>
        <div>
            <h1>Gestion des Commandes</h1>
            <p>Suivi, filtrage et encaissement des commandes du restaurant</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/commandes?action=new" class="btn btn-primary">+ Nouvelle Commande</a>
</div>

<div class="rs-filter-card">
    <form method="get" action="${pageContext.request.contextPath}/commandes" class="rs-filter-form">
        <div class="rs-filter-group">
            <label for="numeroTable">N° Table</label>
            <input type="number" id="numeroTable" name="numeroTable" value="${filtreTable}" placeholder="Ex: 2" style="width: 140px;" />
        </div>
        <div class="rs-filter-group">
            <label for="statut">Statut</label>
            <select id="statut" name="statut" style="width: 190px;">
                <option value="">-- Tous les statuts --</option>
                <option value="EN_COURS" ${filtreStatut == 'EN_COURS' ? 'selected' : ''}>En cours</option>
                <option value="PAYEE" ${filtreStatut == 'PAYEE' ? 'selected' : ''}>Payée</option>
                <option value="ANNULEE" ${filtreStatut == 'ANNULEE' ? 'selected' : ''}>Annulée</option>
            </select>
        </div>
        <div class="rs-filter-actions">
            <button type="submit" class="btn btn-primary">Filtrer</button>
            <a href="${pageContext.request.contextPath}/commandes" class="rs-btn-reset">Réinitialiser</a>
        </div>
    </form>
</div>

<div class="rs-table-card">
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
                    <td><strong>#${cmd.id}</strong></td>
                    <td>${cmd.dateCommande}</td>
                    <td>Table ${cmd.numeroTable}</td>
                    <td>${cmd.nomServeur}</td>
                    <td><strong>${cmd.total} DH</strong></td>
                    <td>
                        <c:choose>
                            <c:when test="${cmd.statut == 'EN_COURS'}"><span class="rs-badge rs-badge-cours">EN COURS</span></c:when>
                            <c:when test="${cmd.statut == 'PAYEE'}"><span class="rs-badge rs-badge-payee">PAYÉE</span></c:when>
                            <c:otherwise><span class="rs-badge rs-badge-annulee">ANNULÉE</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/commandes?action=detail&id=${cmd.id}" class="btn btn-primary">Gérer / Détails</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty commandes}">
                <tr>
                    <td colspan="7" class="rs-empty-state">Aucune commande trouvée.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
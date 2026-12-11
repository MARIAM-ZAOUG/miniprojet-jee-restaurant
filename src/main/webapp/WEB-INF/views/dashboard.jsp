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
        margin-bottom: 24px;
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
    .rs-stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(195px, 1fr));
        gap: 16px;
        margin-bottom: 28px;
    }
    .rs-stat-card {
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #e2e8f0);
        border-radius: 14px;
        padding: 18px 20px;
        box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }
    .rs-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 14px rgba(15, 23, 42, 0.06);
    }
    .rs-stat-label {
        font-size: 0.82rem;
        font-weight: 600;
        color: var(--text-muted, #64748b);
        margin: 0 0 8px;
    }
    .rs-stat-value {
        font-size: 1.55rem;
        font-weight: 800;
        margin: 0;
        color: var(--text-main, #0f172a);
    }
    .rs-val-orange { color: #ea580c; }
    .rs-val-green  { color: #16a34a; }
    .rs-val-amber  { color: #d97706; }
    .rs-val-blue   { color: #2563eb; }

    .rs-section-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 14px;
    }
    .rs-section-header h2 {
        margin: 0;
        font-size: 1.15rem;
        font-weight: 700;
        color: var(--text-main, #1e293b);
    }
    .rs-link-all {
        font-size: 0.88rem;
        font-weight: 600;
        color: #ea580c;
        text-decoration: none;
    }
    .rs-link-all:hover {
        text-decoration: underline;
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
</style>

<div class="rs-page-header">
    <div class="rs-title-group">
        <div class="rs-icon-box">📊</div>
        <div>
            <h1>Tableau de bord</h1>
            <p>Aperçu en temps réel de l'activité et des performances du restaurant</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/commandes?action=new" class="btn btn-primary">+ Nouvelle commande</a>
</div>

<div class="rs-stats-grid">
    <div class="rs-stat-card">
        <p class="rs-stat-label">Commandes en cours</p>
        <h3 class="rs-stat-value rs-val-amber">${stats.commandesEnCours}</h3>
    </div>
    <div class="rs-stat-card">
        <p class="rs-stat-label">Commandes payées</p>
        <h3 class="rs-stat-value rs-val-green">${stats.commandesPayees}</h3>
    </div>
    <div class="rs-stat-card">
        <p class="rs-stat-label">Chiffre d'affaires</p>
        <h3 class="rs-stat-value rs-val-orange">${stats.chiffreAffaires} DH</h3>
    </div>
    <div class="rs-stat-card">
        <p class="rs-stat-label">Plats au menu</p>
        <h3 class="rs-stat-value rs-val-blue">${stats.totalPlats}</h3>
    </div>
    <div class="rs-stat-card">
        <p class="rs-stat-label">Tables totales</p>
        <h3 class="rs-stat-value">${stats.totalTables}</h3>
    </div>
</div>

<div class="rs-section-header">
    <h2>Dernières commandes</h2>
    <a href="${pageContext.request.contextPath}/commandes" class="rs-link-all">Voir toutes les commandes →</a>
</div>

<div class="rs-table-card">
    <table>
        <thead>
            <tr>
                <th>N°</th>
                <th>Date</th>
                <th>Table</th>
                <th>Serveur</th>
                <th>Total</th>
                <th>Statut</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="cmd" items="${stats.commandesRecentes}">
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
                        <a href="${pageContext.request.contextPath}/commandes?action=detail&id=${cmd.id}" class="btn btn-primary">Détails</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
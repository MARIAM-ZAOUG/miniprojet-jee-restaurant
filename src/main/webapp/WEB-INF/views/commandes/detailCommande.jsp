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
    .rs-btn-secondary {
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
    .rs-btn-secondary:hover {
        background: #e2e8f0;
        color: #1e293b;
    }
    .rs-meta-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
        gap: 14px;
        margin-bottom: 24px;
    }
    .rs-meta-card {
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #e2e8f0);
        border-radius: 14px;
        padding: 14px 18px;
        box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
    }
    .rs-meta-label {
        display: block;
        font-size: 0.78rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.4px;
        color: var(--text-muted, #64748b);
        margin-bottom: 6px;
    }
    .rs-meta-value {
        font-size: 1rem;
        font-weight: 700;
        color: var(--text-main, #0f172a);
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
    .rs-section-title {
        font-size: 1.12rem;
        font-weight: 700;
        color: var(--text-main, #1e293b);
        margin: 0 0 12px;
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
    .rs-total-bar {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        gap: 14px;
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #e2e8f0);
        border-radius: 14px;
        padding: 16px 22px;
        margin-top: 16px;
        margin-bottom: 24px;
        box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
    }
    .rs-total-label {
        font-size: 0.95rem;
        font-weight: 600;
        color: var(--text-muted, #64748b);
    }
    .rs-total-amount {
        font-size: 1.45rem;
        font-weight: 800;
        color: #ea580c;
    }
    .rs-action-card {
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #e2e8f0);
        border-radius: 16px;
        padding: 22px;
        margin-bottom: 20px;
        box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
    }
    .rs-action-card h3 {
        margin: 0 0 16px;
        font-size: 1.05rem;
        font-weight: 700;
        color: var(--text-main, #1e293b);
    }
    .rs-add-form {
        display: flex;
        flex-wrap: wrap;
        gap: 14px;
        align-items: flex-end;
        margin: 0;
    }
    .rs-field-group {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }
    .rs-field-group label {
        font-size: 0.82rem;
        font-weight: 600;
        color: var(--text-muted, #64748b);
        margin: 0;
    }
    .rs-field-group select,
    .rs-field-group input {
        height: 42px;
        padding: 0 12px;
        border-radius: 10px;
        border: 1px solid var(--border-color, #cbd5e1);
        background: var(--bg-body, #f8fafc);
        color: var(--text-main, #1e293b);
        font-size: 0.92rem;
        margin: 0;
    }
    .rs-field-group select:focus,
    .rs-field-group input:focus {
        outline: none;
        border-color: #ea580c;
        box-shadow: 0 0 0 3px rgba(234, 88, 12, 0.14);
    }
    .rs-bottom-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 12px;
        align-items: center;
    }
    .rs-btn-success {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        height: 42px;
        padding: 0 20px;
        border-radius: 10px;
        background: #16a34a;
        color: #ffffff;
        font-weight: 600;
        font-size: 0.92rem;
        border: none;
        cursor: pointer;
        transition: background 0.15s ease;
    }
    .rs-btn-success:hover {
        background: #15803d;
    }
    .rs-btn-danger {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        height: 42px;
        padding: 0 18px;
        border-radius: 10px;
        background: #fee2e2;
        color: #dc2626;
        font-weight: 600;
        font-size: 0.92rem;
        border: 1px solid #fecaca;
        cursor: pointer;
        transition: background 0.15s ease;
    }
    .rs-btn-danger:hover {
        background: #fecaca;
    }
    .rs-btn-remove {
        padding: 6px 12px;
        border-radius: 8px;
        background: #fee2e2;
        color: #dc2626;
        font-size: 0.82rem;
        font-weight: 600;
        border: 1px solid #fecaca;
        cursor: pointer;
        transition: background 0.15s ease;
    }
    .rs-btn-remove:hover {
        background: #fecaca;
    }
</style>

<div class="rs-page-header">
    <div class="rs-title-group">
        <div class="rs-icon-box">🧾</div>
        <div>
            <h1>Commande #${commande.id}</h1>
            <p>Détail des plats commandés, ajout d'articles et règlement</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/commandes" class="rs-btn-secondary">← Retour à la liste</a>
</div>

<div class="rs-meta-grid">
    <div class="rs-meta-card">
        <span class="rs-meta-label">Table</span>
        <span class="rs-meta-value">Table N° ${commande.numeroTable}</span>
    </div>
    <div class="rs-meta-card">
        <span class="rs-meta-label">Serveur</span>
        <span class="rs-meta-value">${commande.nomServeur}</span>
    </div>
    <div class="rs-meta-card">
        <span class="rs-meta-label">Date</span>
        <span class="rs-meta-value">${commande.dateCommande}</span>
    </div>
    <div class="rs-meta-card">
        <span class="rs-meta-label">Statut</span>
        <div>
            <c:choose>
                <c:when test="${commande.statut == 'EN_COURS'}"><span class="rs-badge rs-badge-cours">EN COURS</span></c:when>
                <c:when test="${commande.statut == 'PAYEE'}"><span class="rs-badge rs-badge-payee">PAYÉE</span></c:when>
                <c:otherwise><span class="rs-badge rs-badge-annulee">ANNULÉE</span></c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<h2 class="rs-section-title">Plats commandés</h2>
<div class="rs-table-card">
    <table>
        <thead>
            <tr>
                <th>Plat</th>
                <th>Prix unitaire</th>
                <th>Quantité</th>
                <th>Sous-total</th>
                <c:if test="${commande.statut == 'EN_COURS'}">
                    <th>Action</th>
                </c:if>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="ligne" items="${commande.lignes}">
                <tr>
                    <td><strong>${ligne.nomPlat}</strong></td>
                    <td>${ligne.prixUnitaire} DH</td>
                    <td>${ligne.quantite}</td>
                    <td><strong>${ligne.sousTotal} DH</strong></td>
                    <c:if test="${commande.statut == 'EN_COURS'}">
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/commandes" style="display:inline; margin:0;">
                                <input type="hidden" name="action" value="deleteLigne" />
                                <input type="hidden" name="commandeId" value="${commande.id}" />
                                <input type="hidden" name="ligneId" value="${ligne.id}" />
                                <button type="submit" class="rs-btn-remove" onclick="return confirm('Supprimer ce plat de la commande ?');">Retirer</button>
                            </form>
                        </td>
                    </c:if>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<div class="rs-total-bar">
    <span class="rs-total-label">Total à payer :</span>
    <span class="rs-total-amount">${commande.total} DH</span>
</div>

<c:if test="${commande.statut == 'EN_COURS'}">
    <div class="rs-action-card">
        <h3>Ajouter un plat à cette commande</h3>
        <form method="post" action="${pageContext.request.contextPath}/commandes" class="rs-add-form">
            <input type="hidden" name="action" value="addLigne" />
            <input type="hidden" name="commandeId" value="${commande.id}" />
            <div class="rs-field-group">
                <label for="platId">Plat</label>
                <select id="platId" name="platId" required style="width: 290px;">
                    <c:forEach var="p" items="${plats}">
                        <c:if test="${p.disponible}">
                            <option value="${p.id}">${p.nom} — ${p.prix} DH</option>
                        </c:if>
                    </c:forEach>
                </select>
            </div>
            <div class="rs-field-group">
                <label for="quantite">Quantité</label>
                <input type="number" id="quantite" name="quantite" value="1" min="1" required style="width: 110px;" />
            </div>
            <button type="submit" class="btn btn-primary">+ Ajouter</button>
        </form>
    </div>

    <div class="rs-bottom-actions">
        <form method="post" action="${pageContext.request.contextPath}/commandes" style="margin:0;">
            <input type="hidden" name="action" value="payer" />
            <input type="hidden" name="commandeId" value="${commande.id}" />
            <button type="submit" class="rs-btn-success" onclick="return confirm('Confirmer le paiement et libérer la table ?');">Encaisser (Marquer Payée)</button>
        </form>

        <form method="post" action="${pageContext.request.contextPath}/commandes" style="margin:0;">
            <input type="hidden" name="action" value="annuler" />
            <input type="hidden" name="commandeId" value="${commande.id}" />
            <button type="submit" class="rs-btn-danger" onclick="return confirm('Voulez-vous vraiment annuler cette commande ?');">Annuler la commande</button>
        </form>
    </div>
</c:if>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<style>
    :root {
        --primary-orange: #ea580c;
        --primary-orange-hover: #c2410c;
        --bg-light: #f8fafc;
        --border-color: #e2e8f0;
    }

    .plats-container {
        padding: 24px;
        background-color: #f8fafc;
        min-height: calc(100vh - 120px);
    }

    /* Header Section */
    .plats-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 16px;
        margin-bottom: 24px;
    }
    .plats-header h2 {
        margin: 0;
        font-size: 24px;
        font-weight: 700;
        color: #0f172a;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .plats-header p {
        margin: 4px 0 0;
        font-size: 14px;
        color: #64748b;
    }
    .btn-add-plat {
        background-color: var(--primary-orange);
        color: #ffffff;
        text-decoration: none;
        padding: 11px 20px;
        border-radius: 10px;
        font-weight: 600;
        font-size: 14px;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        white-space: nowrap;
        box-shadow: 0 4px 6px -1px rgba(234, 88, 12, 0.2);
        transition: all 0.2s ease;
    }
    .btn-add-plat:hover {
        background-color: var(--primary-orange-hover);
        transform: translateY(-1px);
        box-shadow: 0 6px 12px -1px rgba(234, 88, 12, 0.3);
    }

    /* Stat Cards Section */
    .plats-stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 16px;
        margin-bottom: 24px;
    }
    .stat-card {
        background: #ffffff;
        border-radius: 12px;
        padding: 16px 20px;
        border: 1px solid var(--border-color);
        display: flex;
        align-items: center;
        justify-content: space-between;
        box-shadow: 0 1px 3px rgba(0,0,0,0.05);
    }
    .stat-info h3 {
        font-size: 13px;
        font-weight: 600;
        color: #64748b;
        margin: 0 0 6px 0;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    .stat-info .stat-number {
        font-size: 24px;
        font-weight: 700;
        color: #0f172a;
        margin: 0;
    }
    .stat-icon {
        width: 44px;
        height: 44px;
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
    }
    .stat-icon.total { background: #eff6ff; color: #2563eb; }
    .stat-icon.dispo { background: #ecfdf5; color: #059669; }
    .stat-icon.indispo { background: #fef2f2; color: #dc2626; }

    /* Filter Bar */
    .plats-filter-bar {
        background: #ffffff;
        padding: 16px;
        border-radius: 12px;
        border: 1px solid var(--border-color);
        display: flex;
        flex-wrap: wrap;
        gap: 12px;
        align-items: center;
        margin-bottom: 24px;
        box-shadow: 0 1px 3px rgba(0,0,0,0.02);
    }
    .filter-input-group {
        display: flex;
        align-items: center;
        gap: 8px;
        flex: 1;
        min-width: 240px;
    }
    .plats-filter-bar input[type="text"] {
        flex: 1;
        padding: 10px 14px;
        border: 1px solid #cbd5e1;
        border-radius: 8px;
        font-size: 14px;
        outline: none;
        transition: border-color 0.15s;
    }
    .plats-filter-bar input[type="text"]:focus {
        border-color: var(--primary-orange);
    }
    .plats-filter-bar select {
        padding: 10px 14px;
        border: 1px solid #cbd5e1;
        border-radius: 8px;
        font-size: 14px;
        min-width: 180px;
        background-color: #fff;
        outline: none;
    }
    .plats-filter-bar select:focus {
        border-color: var(--primary-orange);
    }
    .btn-filter {
        background-color: var(--primary-orange);
        color: #fff;
        border: none;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 600;
        font-size: 14px;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        white-space: nowrap;
        transition: background-color 0.15s;
    }
    .btn-filter:hover {
        background-color: var(--primary-orange-hover);
    }
    .btn-reset {
        background-color: #f1f5f9;
        color: #475569;
        border: 1px solid #cbd5e1;
        padding: 9px 18px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 600;
        font-size: 14px;
        white-space: nowrap;
        transition: all 0.15s;
    }
    .btn-reset:hover {
        background-color: #e2e8f0;
        color: #0f172a;
    }

    /* Table Card */
    .table-container {
        background: #ffffff;
        border-radius: 12px;
        border: 1px solid var(--border-color);
        box-shadow: 0 1px 3px rgba(0,0,0,0.05);
        overflow-x: auto;
    }
    .plats-table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
        text-align: left;
    }
    .plats-table th {
        background-color: #f8fafc;
        padding: 14px 20px;
        font-size: 12px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        color: #64748b;
        border-bottom: 1px solid var(--border-color);
        white-space: nowrap;
    }
    .plats-table td {
        padding: 14px 20px;
        border-bottom: 1px solid #f1f5f9;
        color: #334155;
        vertical-align: middle;
    }
    .plats-table tbody tr:hover td {
        background-color: #f8fafc;
    }

    /* Plat Item Column (Image + Name) */
    .plat-item-cell {
        display: flex;
        align-items: center;
        gap: 12px;
    }
    .plat-img-wrapper {
        width: 50px;
        height: 50px;
        border-radius: 10px;
        overflow: hidden;
        background-color: #f1f5f9;
        display: flex;
        align-items: center;
        justify-content: center;
        border: 1px solid #e2e8f0;
        flex-shrink: 0;
    }
    .plat-img-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }
    .plat-img-fallback {
        font-size: 20px;
    }
    .plat-meta {
        display: flex;
        flex-direction: column;
    }
    .plat-name {
        font-weight: 600;
        color: #0f172a;
        font-size: 14.5px;
        white-space: nowrap;
    }

    /* Category Badges */
    .badge-cat {
        padding: 4px 10px;
        border-radius: 6px;
        font-size: 11px;
        font-weight: 600;
        display: inline-block;
        text-transform: uppercase;
        white-space: nowrap;
    }
    .badge-cat.entree { background-color: #ecfdf5; color: #047857; border: 1px solid #a7f3d0; }
    .badge-cat.plat { background-color: #fff7ed; color: #c2410c; border: 1px solid #ffedd5; }
    .badge-cat.dessert { background-color: #fdf2f8; color: #be185d; border: 1px solid #fbcfe8; }
    .badge-cat.boisson { background-color: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; }
    .badge-cat.autre { background-color: #f1f5f9; color: #475569; border: 1px solid #cbd5e1; }

    /* Price tag */
    .price-tag {
        font-weight: 700;
        color: #0f172a;
        font-size: 14px;
        white-space: nowrap;
    }

    /* Availability Badges */
    .badge-status {
        display: inline-flex;
        align-items: center;
        gap: 5px;
        padding: 4px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        white-space: nowrap;
    }
    .badge-status.dispo {
        background-color: #dcfce7;
        color: #15803d;
    }
    .badge-status.dispo::before {
        content: "";
        width: 6px;
        height: 6px;
        border-radius: 50%;
        background-color: #22c55e;
    }
    .badge-status.indispo {
        background-color: #fee2e2;
        color: #b91c1c;
    }
    .badge-status.indispo::before {
        content: "";
        width: 6px;
        height: 6px;
        border-radius: 50%;
        background-color: #ef4444;
    }

    /* Action Buttons */
    .actions-group {
        display: flex;
        align-items: center;
        justify-content: flex-end;
        gap: 8px;
        flex-wrap: nowrap;
    }
    .btn-action-edit {
        background-color: #f1f5f9;
        color: #1e293b;
        border: 1px solid #cbd5e1;
        padding: 6px 12px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
        font-size: 13px;
        display: inline-flex;
        align-items: center;
        gap: 4px;
        white-space: nowrap;
        transition: all 0.15s;
    }
    .btn-action-edit:hover {
        background-color: #e2e8f0;
        color: #0f172a;
        border-color: #94a3b8;
    }
    .btn-action-delete {
        background-color: #fef2f2;
        color: #dc2626;
        border: 1px solid #fecaca;
        padding: 6px 12px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
        font-size: 13px;
        display: inline-flex;
        align-items: center;
        gap: 4px;
        white-space: nowrap;
        transition: all 0.15s;
    }
    .btn-action-delete:hover {
        background-color: #dc2626;
        color: #ffffff;
        border-color: #dc2626;
    }

    /* Alerts */
    .alert-banner {
        padding: 12px 16px;
        border-radius: 10px;
        margin-bottom: 20px;
        font-size: 14px;
        font-weight: 500;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .alert-banner-success {
        background-color: #ecfdf5;
        border: 1px solid #a7f3d0;
        color: #065f46;
    }
    .alert-banner-error {
        background-color: #fef2f2;
        border: 1px solid #fca5a5;
        color: #991b1b;
    }
</style>

<div class="plats-container">
    <!-- Header -->
    <div class="plats-header">
        <div>
            <h2>🍽️ Gestion des Plats (Menu)</h2>
            <p>Consultez, filtrez et gérez la carte des plats de votre restaurant.</p>
        </div>
        <a href="${pageContext.request.contextPath}/plats?action=new" class="btn-add-plat">
            <span>+</span> Nouveau plat
        </a>
    </div>

    <!-- Alert Notifications -->
    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert-banner alert-banner-success">
            <span>✅</span> <c:out value="${sessionScope.successMessage}" />
        </div>
        <c:remove var="successMessage" scope="session" />
    </c:if>

    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert-banner alert-banner-error">
            <span>⚠️</span> <c:out value="${sessionScope.errorMessage}" />
        </div>
        <c:remove var="errorMessage" scope="session" />
    </c:if>

    <!-- Stats Cards (KPI) -->
    <c:set var="totalPlats" value="0" />
    <c:set var="dispoCount" value="0" />
    <c:set var="indispoCount" value="0" />
    <c:forEach var="p" items="${plats}">
        <c:set var="totalPlats" value="${totalPlats + 1}" />
        <c:choose>
            <c:when test="${p.disponible}">
                <c:set var="dispoCount" value="${dispoCount + 1}" />
            </c:when>
            <c:otherwise>
                <c:set var="indispoCount" value="${indispoCount + 1}" />
            </c:otherwise>
        </c:choose>
    </c:forEach>

    <div class="plats-stats">
        <div class="stat-card">
            <div class="stat-info">
                <h3>Total des Plats</h3>
                <p class="stat-number"><c:out value="${totalPlats}" /></p>
            </div>
            <div class="stat-icon total">📜</div>
        </div>
        <div class="stat-card">
            <div class="stat-info">
                <h3>Disponibles</h3>
                <p class="stat-number" style="color: #059669;"><c:out value="${dispoCount}" /></p>
            </div>
            <div class="stat-icon dispo">✅</div>
        </div>
        <div class="stat-card">
            <div class="stat-info">
                <h3>Indisponibles</h3>
                <p class="stat-number" style="color: #dc2626;"><c:out value="${indispoCount}" /></p>
            </div>
            <div class="stat-icon indispo">❌</div>
        </div>
    </div>

    <!-- Search and Filters -->
    <form method="get" action="${pageContext.request.contextPath}/plats" class="plats-filter-bar">
        <div class="filter-input-group">
            <input type="text" name="motCle" placeholder="Rechercher un plat par nom..."
                   value="<c:out value='${filtreMotCle}' />" />
        </div>

        <select name="categorie">
            <option value="">Toutes les catégories</option>
            <option value="ENTREE" ${filtreCategorie == 'ENTREE' ? 'selected' : ''}>🥗 ENTREE</option>
            <option value="PLAT" ${filtreCategorie == 'PLAT' ? 'selected' : ''}>🍲 PLAT PRINCIPAL</option>
            <option value="DESSERT" ${filtreCategorie == 'DESSERT' ? 'selected' : ''}>🍰 DESSERT</option>
            <option value="BOISSON" ${filtreCategorie == 'BOISSON' ? 'selected' : ''}>🥤 BOISSON</option>
        </select>

        <button type="submit" class="btn-filter">🔍 Filtrer</button>
        <a href="${pageContext.request.contextPath}/plats" class="btn-reset">Réinitialiser</a>
    </form>

    <!-- Main Table -->
    <div class="table-container">
        <table class="plats-table">
            <thead>
                <tr>
                    <th style="width: 70px;">ID</th>
                    <th>Nom du Plat</th>
                    <th>Catégorie</th>
                    <th>Prix</th>
                    <th>Statut</th>
                    <th style="text-align: right; width: 220px;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="plat" items="${plats}">
                    <tr>
                        <td>
                            <span style="font-weight: 500; color: #64748b;">#<c:out value="${plat.id}" /></span>
                        </td>
                        <td>
                            <div class="plat-item-cell">
                                <div class="plat-img-wrapper">
                                    <img src="${pageContext.request.contextPath}/assets/img/plats/${plat.id}.jpg"
                                         alt="<c:out value='${plat.nom}' />"
                                         onerror="this.style.display='none'; this.nextElementSibling.style.display='inline';" />
                                    <span class="plat-img-fallback" style="display: none;">🍽️</span>
                                </div>
                                <div class="plat-meta">
                                    <span class="plat-name"><c:out value="${plat.nom}" /></span>
                                </div>
                            </div>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${plat.categorie == 'ENTREE'}">
                                    <span class="badge-cat entree">Entrée</span>
                                </c:when>
                                <c:when test="${plat.categorie == 'PLAT'}">
                                    <span class="badge-cat plat">Plat</span>
                                </c:when>
                                <c:when test="${plat.categorie == 'DESSERT'}">
                                    <span class="badge-cat dessert">Dessert</span>
                                </c:when>
                                <c:when test="${plat.categorie == 'BOISSON'}">
                                    <span class="badge-cat boisson">Boisson</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-cat autre"><c:out value="${plat.categorie}" /></span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <span class="price-tag">
                                <fmt:formatNumber value="${plat.prix}" type="number" minFractionDigits="2" maxFractionDigits="2" /> DH
                            </span>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${plat.disponible}">
                                    <span class="badge-status dispo">Disponible</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-status indispo">Indisponible</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <div class="actions-group">
                                <a href="${pageContext.request.contextPath}/plats?action=edit&id=${plat.id}"
                                   class="btn-action-edit">
                                    ✏️ Modifier
                                </a>
                                <a href="${pageContext.request.contextPath}/plats?action=delete&id=${plat.id}"
                                   class="btn-action-delete"
                                   onclick="return confirm('Voulez-vous vraiment supprimer ce plat ?');">
                                    🗑️ Supprimer
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty plats}">
                    <tr>
                        <td colspan="6" style="text-align: center; padding: 40px; color: #94a3b8;">
                            <div style="font-size: 32px; margin-bottom: 12px;">🔍</div>
                            <div style="font-weight: 600; color: #64748b; font-size: 15px;">Aucun plat trouvé</div>
                            <div style="font-size: 13px; margin-top: 4px;">Essayez de modifier vos critères de recherche.</div>
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
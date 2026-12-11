<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<c:set var="totalTables" value="0" />
<c:set var="tablesLibres" value="0" />
<c:set var="tablesOccupees" value="0" />
<c:set var="capaciteTotale" value="0" />
<c:forEach var="t" items="${tables}">
    <c:set var="totalTables" value="${totalTables + 1}" />
    <c:set var="capaciteTotale" value="${capaciteTotale + t.capacite}" />
    <c:if test="${t.statut == 'LIBRE'}"><c:set var="tablesLibres" value="${tablesLibres + 1}" /></c:if>
    <c:if test="${t.statut == 'OCCUPEE'}"><c:set var="tablesOccupees" value="${tablesOccupees + 1}" /></c:if>
</c:forEach>

<div class="page-header">
    <div class="page-header-left">
        <div class="page-icon"><i class="fa-solid fa-chair"></i></div>
        <div>
            <div class="title-row">
                <h2>Gestion des Tables</h2>
                <span class="live-badge"><span class="live-dot"></span> En temps réel</span>
            </div>
            <p>Suivi en temps réel et gestion des tables du restaurant</p>
        </div>
    </div>
    <div class="view-toggle">
        <button type="button" id="btnListView" class="view-btn active" onclick="switchView('list')">
            <i class="fa-solid fa-list"></i> Liste
        </button>
        <button type="button" id="btnGridView" class="view-btn" onclick="switchView('grid')">
            <i class="fa-solid fa-grip"></i> Plan de salle
        </button>
    </div>
</div>

<c:if test="${not empty sessionScope.successMessage}">
    <div class="alert-success">${sessionScope.successMessage}</div>
    <c:remove var="successMessage" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.errorMessage}">
    <div class="alert-error">${sessionScope.errorMessage}</div>
    <c:remove var="errorMessage" scope="session" />
</c:if>

<div class="stats-grid">
    <div class="stat-card"><div class="stat-label">Total Tables</div><div class="stat-value">${totalTables} tables</div></div>
    <div class="stat-card"><div class="stat-label">Tables Libres</div><div class="stat-value green">${tablesLibres} libres</div></div>
    <div class="stat-card"><div class="stat-label">Tables Occupées</div><div class="stat-value">${tablesOccupees} occupées</div></div>
    <div class="stat-card"><div class="stat-label">Capacité Totale</div><div class="stat-value">${capaciteTotale} couverts</div></div>
</div>

<c:set var="tauxOccupation" value="${totalTables > 0 ? ((tablesOccupees * 100) / totalTables).intValue() : 0}" />
<div class="occupancy-card">
    <div class="occupancy-header">
        <span><i class="fa-solid fa-chart-pie" style="color: var(--primary); margin-right: 6px;"></i> Taux d'occupation de la salle</span>
        <span class="occupancy-meta"><strong>${tauxOccupation}%</strong> (${tablesOccupees} / ${totalTables} tables occupées)</span>
    </div>
    <div class="progress-track">
        <div class="progress-fill ${tauxOccupation >= 80 ? 'high' : (tauxOccupation >= 50 ? 'medium' : 'low')}"
             style="width: ${tauxOccupation}%;"></div>
    </div>
</div>
<div class="filter-bar">
    <form action="${pageContext.request.contextPath}/tables" method="get" class="filter-form">
        <input type="text" name="numero" placeholder="N° de table" value="${param.numero}" />
        <select name="statut">
            <option value="">-- Tous les statuts --</option>
            <option value="LIBRE" ${param.statut == 'LIBRE' ? 'selected' : ''}>LIBRE</option>
            <option value="OCCUPEE" ${param.statut == 'OCCUPEE' ? 'selected' : ''}>OCCUPÉE</option>
        </select>
        <button type="submit" class="btn-primary">Filtrer</button>
    </form>

    <div style="display: flex; gap: 10px; align-items: center;">
        <button type="button" class="btn-tool" onclick="window.print()">
            <i class="fa-solid fa-print"></i> Imprimer
        </button>
        <a href="${pageContext.request.contextPath}/tables?action=new" class="btn-outline">
            <i class="fa-solid fa-plus"></i> Ajouter une table
        </a>
    </div>
</div>
<!-- 1. عرض الجدول (Vue Liste) -->
<div id="listView" class="table-card">
    <table>
        <thead>
            <tr>
                <th>Numéro</th>
                <th>Capacité</th>
                <th>Statut</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="t" items="${tables}">
                <tr>
                    <td><div class="table-name"><i class="fa-solid fa-chair"></i> Table n°${t.numero}</div></td>
                    <td>${t.capacite} places</td>
                    <td>
                        <c:choose>
                            <c:when test="${t.statut == 'LIBRE'}"><span class="badge badge-libre">LIBRE</span></c:when>
                            <c:otherwise><span class="badge badge-occupee">OCCUPÉE</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <div class="action-links">
                            <a href="${pageContext.request.contextPath}/tables?action=edit&id=${t.id}" class="link-edit">Modifier</a>
                            <a href="#" class="link-delete"
                               onclick="return openDeleteModal('${pageContext.request.contextPath}/tables?action=delete&id=${t.id}', 'Voulez-vous vraiment supprimer la Table n°${t.numero} ?');">
                                <i class="fa-regular fa-trash-can"></i> Supprimer
                            </a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>


<div id="gridView" class="tables-grid" style="display: none;">
    <c:forEach var="t" items="${tables}">
        <div class="table-grid-card ${t.statut == 'OCCUPEE' ? 'occupee' : ''}">
            <div class="tcard-top">
                <div class="tcard-num"><i class="fa-solid fa-chair"></i> Table n°${t.numero}</div>
                <c:choose>
                    <c:when test="${t.statut == 'LIBRE'}"><span class="badge badge-libre">LIBRE</span></c:when>
                    <c:otherwise><span class="badge badge-occupee">OCCUPÉE</span></c:otherwise>
                </c:choose>
            </div>
            <div class="tcard-cap">
                <i class="fa-solid fa-users"></i> Capacité : <strong>${t.capacite} places</strong>
            </div>
            <div class="tcard-actions">
                <a href="${pageContext.request.contextPath}/tables?action=edit&id=${t.id}" class="link-edit">Modifier</a>
                <a href="#" class="link-delete"
                   onclick="return openDeleteModal('${pageContext.request.contextPath}/tables?action=delete&id=${t.id}', 'Voulez-vous vraiment supprimer la Table n°${t.numero} ?');">
                    <i class="fa-regular fa-trash-can"></i> Supprimer
                </a>
            </div>
        </div>
    </c:forEach>
</div>

<script>
    function switchView(mode) {
        const list = document.getElementById('listView');
        const grid = document.getElementById('gridView');
        const btnList = document.getElementById('btnListView');
        const btnGrid = document.getElementById('btnGridView');
        if (mode === 'grid') {
            list.style.display = 'none';
            grid.style.display = 'grid';
            btnGrid.classList.add('active');
            btnList.classList.remove('active');
        } else {
            list.style.display = 'block';
            grid.style.display = 'none';
            btnList.classList.add('active');
            btnGrid.classList.remove('active');
        }
    }
</script>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
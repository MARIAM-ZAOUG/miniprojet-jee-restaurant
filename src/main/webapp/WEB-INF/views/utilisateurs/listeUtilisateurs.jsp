<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<c:set var="totalUsers" value="0" />
<c:set var="totalAdmins" value="0" />
<c:set var="totalServeurs" value="0" />
<c:forEach var="u" items="${utilisateurs}">
    <c:set var="totalUsers" value="${totalUsers + 1}" />
    <c:if test="${u.role == 'ADMIN'}"><c:set var="totalAdmins" value="${totalAdmins + 1}" /></c:if>
    <c:if test="${u.role == 'SERVEUR'}"><c:set var="totalServeurs" value="${totalServeurs + 1}" /></c:if>
</c:forEach>

<div class="page-header">
    <div class="page-header-left">
        <div class="page-icon"><i class="fa-solid fa-users"></i></div>
        <div>
            <h2>Gestion des Utilisateurs</h2>
            <p>Administration des comptes et des rôles d'accès du personnel</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/utilisateurs?action=new" class="btn-primary">
        <i class="fa-solid fa-user-plus"></i> Ajouter un utilisateur
    </a>
</div>

<c:if test="${not empty sessionScope.successMessage}">
    <div class="alert-success">${sessionScope.successMessage}</div>
    <c:remove var="successMessage" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.errorMessage}">
    <div class="alert-error">${sessionScope.errorMessage}</div>
    <c:remove var="errorMessage" scope="session" />
</c:if>

<div class="stats-grid" style="grid-template-columns: repeat(3, 1fr);">
    <div class="stat-card"><div class="stat-label">Total Utilisateurs</div><div class="stat-value">${totalUsers} comptes</div></div>
    <div class="stat-card"><div class="stat-label">Administrateurs</div><div class="stat-value" style="color: #7C3AED;">${totalAdmins} admin(s)</div></div>
    <div class="stat-card"><div class="stat-label">Serveurs</div><div class="stat-value" style="color: #0284C7;">${totalServeurs} serveur(s)</div></div>
</div>

<!-- شريط البحث الفوري -->
<div class="filter-bar">
    <div class="search-box">
        <i class="fa-solid fa-magnifying-glass"></i>
        <input type="text" id="userSearch" placeholder="Rechercher par nom, login ou rôle..." onkeyup="filterUsers()" />
    </div>
</div>

<div class="table-card">
    <table id="usersTable">
        <thead>
            <tr>
                <th>Nom complet</th>
                <th>Login</th>
                <th>Rôle</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="u" items="${utilisateurs}">
                <tr>
                    <td><div class="table-name"><i class="fa-regular fa-circle-user"></i> ${u.nomComplet}</div></td>
                    <td><code>${u.login}</code></td>
                    <td>
                        <c:choose>
                            <c:when test="${u.role == 'ADMIN'}"><span class="badge badge-admin">ADMIN</span></c:when>
                            <c:otherwise><span class="badge badge-serveur">SERVEUR</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <div class="action-links">
                            <a href="${pageContext.request.contextPath}/utilisateurs?action=edit&id=${u.id}" class="link-edit">Modifier</a>
                            <c:if test="${u.id != sessionScope.utilisateurConnecte.id}">
                                <a href="#" class="link-delete"
                                   onclick="return openDeleteModal('${pageContext.request.contextPath}/utilisateurs?action=delete&id=${u.id}', 'Voulez-vous vraiment supprimer l\'utilisateur ${u.nomComplet} ?');">
                                    <i class="fa-regular fa-trash-can"></i> Supprimer
                                </a>
                            </c:if>
                        </div>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script>
    function filterUsers() {
        const query = document.getElementById('userSearch').value.toLowerCase();
        const rows = document.querySelectorAll('#usersTable tbody tr');
        rows.forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(query) ? '' : 'none';
        });
    }
</script>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
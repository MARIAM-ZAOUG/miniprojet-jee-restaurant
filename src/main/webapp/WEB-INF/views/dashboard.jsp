<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<h1>Tableau de bord</h1>

<div class="cards">
    <div class="card">
        <p>Commandes en cours</p>
        <h3>${stats.commandesEnCours}</h3>
    </div>
    <div class="card" style="border-left-color: #27ae60;">
        <p>Commandes payées</p>
        <h3>${stats.commandesPayees}</h3>
    </div>
    <div class="card" style="border-left-color: #8e44ad;">
        <p>Chiffre d'affaires</p>
        <h3>${stats.chiffreAffaires} DH</h3>
    </div>
    <div class="card" style="border-left-color: #e67e22;">
        <p>Plats au menu</p>
        <h3>${stats.totalPlats}</h3>
    </div>
    <div class="card" style="border-left-color: #34495e;">
        <p>Tables totales</p>
        <h3>${stats.totalTables}</h3>
    </div>
</div>

<h2>Dernières commandes</h2>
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
                    <a href="${pageContext.request.contextPath}/commandes?action=detail&id=${cmd.id}" class="btn btn-primary">Détails</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
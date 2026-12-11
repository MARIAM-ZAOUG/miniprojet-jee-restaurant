<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<div style="display: flex; justify-content: space-between; align-items: center;">
    <h1>Détails de la Commande #${commande.id}</h1>
    <a href="${pageContext.request.contextPath}/commandes" class="btn btn-primary">Retour à la liste</a>
</div>

<p>
    <strong>Table :</strong> Table N° ${commande.numeroTable} &nbsp;|&nbsp;
    <strong>Serveur :</strong> ${commande.nomServeur} &nbsp;|&nbsp;
    <strong>Date :</strong> ${commande.dateCommande} &nbsp;|&nbsp;
    <strong>Statut :</strong> ${commande.statut}
</p>

<h2>Plats commandés</h2>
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
                <td>${ligne.nomPlat}</td>
                <td>${ligne.prixUnitaire} DH</td>
                <td>${ligne.quantite}</td>
                <td><strong>${ligne.sousTotal} DH</strong></td>
                <c:if test="${commande.statut == 'EN_COURS'}">
                    <td>
                        <form method="post" action="${pageContext.request.contextPath}/commandes" style="display:inline;">
                            <input type="hidden" name="action" value="deleteLigne" />
                            <input type="hidden" name="commandeId" value="${commande.id}" />
                            <input type="hidden" name="ligneId" value="${ligne.id}" />
                            <button type="submit" class="btn btn-danger" onclick="return confirm('Supprimer ce plat de la commande ?');">Retirer</button>
                        </form>
                    </td>
                </c:if>
            </tr>
        </c:forEach>
    </tbody>
</table>

<h2 style="text-align: right; margin-top: 20px; color: #27ae60;">
    Total à payer : ${commande.total} DH
</h2>

<c:if test="${commande.statut == 'EN_COURS'}">
    <hr />
    <h3>Ajouter un plat à cette commande</h3>
    <form method="post" action="${pageContext.request.contextPath}/commandes" style="display: flex; gap: 10px; align-items: flex-end; margin-bottom: 25px;">
        <input type="hidden" name="action" value="addLigne" />
        <input type="hidden" name="commandeId" value="${commande.id}" />
        <div>
            <label for="platId">Plat :</label>
            <select id="platId" name="platId" required style="width: 280px;">
                <c:forEach var="p" items="${plats}">
                    <c:if test="${p.disponible}">
                        <option value="${p.id}">${p.nom} — ${p.prix} DH</option>
                    </c:if>
                </c:forEach>
            </select>
        </div>
        <div>
            <label for="quantite">Quantité :</label>
            <input type="number" id="quantite" name="quantite" value="1" min="1" required style="width: 100px;" />
        </div>
        <button type="submit" class="btn btn-primary">+ Ajouter</button>
    </form>

    <div style="display: flex; gap: 15px;">
        <form method="post" action="${pageContext.request.contextPath}/commandes">
            <input type="hidden" name="action" value="payer" />
            <input type="hidden" name="commandeId" value="${commande.id}" />
            <button type="submit" class="btn btn-success" onclick="return confirm('Confirmer le paiement et libérer la table ?');">Encaisser (Marquer Payée)</button>
        </form>

        <form method="post" action="${pageContext.request.contextPath}/commandes">
            <input type="hidden" name="action" value="annuler" />
            <input type="hidden" name="commandeId" value="${commande.id}" />
            <button type="submit" class="btn btn-danger" onclick="return confirm('Voulez-vous vraiment annuler cette commande ?');">Annuler la commande</button>
        </form>
    </div>
</c:if>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
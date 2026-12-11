<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<h1>Ouvrir une nouvelle commande</h1>

<form method="post" action="${pageContext.request.contextPath}/commandes">
    <input type="hidden" name="action" value="create" />

    <div class="form-group">
        <label for="tableId">Table disponible :</label>
        <select id="tableId" name="tableId" required>
            <option value="">-- Choisir une table libre --</option>
            <c:forEach var="t" items="${tables}">
                <option value="${t.id}">Table N° ${t.numero} (${t.capacite} places)</option>
            </c:forEach>
        </select>
    </div>

    <div class="form-group">
        <label for="platId">Premier plat à commander :</label>
        <select id="platId" name="platId" required>
            <option value="">-- Choisir un plat --</option>
            <c:forEach var="p" items="${plats}">
                <c:if test="${p.disponible}">
                    <option value="${p.id}">${p.nom} (${p.categorie}) — ${p.prix} DH</option>
                </c:if>
            </c:forEach>
        </select>
    </div>

    <div class="form-group">
        <label for="quantite">Quantité :</label>
        <input type="number" id="quantite" name="quantite" value="1" min="1" required />
    </div>

    <button type="submit" class="btn btn-success">Créer la commande</button>
    <a href="${pageContext.request.contextPath}/commandes" class="btn btn-warning">Annuler</a>
</form>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
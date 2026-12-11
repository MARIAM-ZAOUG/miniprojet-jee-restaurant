<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp" />

<div class="page-header">
    <div class="page-header-left">
        <div class="page-icon">
            <i class="fa-solid fa-user-plus"></i>
        </div>
        <div>
            <h2>${empty utilisateur ? 'Ajouter un utilisateur' : 'Modifier l\'utilisateur'}</h2>
            <p>${empty utilisateur ? 'Créer un nouveau compte pour un membre du personnel' : 'Mettre à jour les informations du compte sélectionné'}</p>
        </div>
    </div>
</div>

<c:if test="${not empty errorMessage}">
    <div class="alert-error">${errorMessage}</div>
</c:if>

<div class="form-card">
    <form action="${pageContext.request.contextPath}/utilisateurs" method="post" autocomplete="off">
        <c:if test="${not empty utilisateur}">
            <input type="hidden" name="id" value="${utilisateur.id}" />
        </c:if>

        <div class="form-group">
            <label for="nomComplet">Nom complet</label>
            <input type="text" id="nomComplet" name="nomComplet" value="${utilisateur.nomComplet}" placeholder="Ex: Youssef Alami" required />
        </div>

        <div class="form-group">
            <label for="login">Identifiant (Login)</label>
            <input type="text" id="login" name="login" value="${utilisateur.login}" placeholder="Ex: y.alami" autocomplete="new-username" required />
        </div>

        <div class="form-group">
            <label for="motDePasse">Mot de passe</label>
            <input type="password" id="motDePasse" name="motDePasse"
                   placeholder="${empty utilisateur ? 'Entrez un mot de passe' : 'Laisser vide pour ne pas modifier'}"
                   autocomplete="new-password"
                   ${empty utilisateur ? 'required' : ''} />
        </div>

        <div class="form-group">
            <label for="role">Rôle</label>
            <select id="role" name="role">
                <option value="SERVEUR" ${utilisateur.role == 'SERVEUR' ? 'selected' : ''}>SERVEUR</option>
                <option value="ADMIN" ${utilisateur.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
            </select>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-primary">
                <i class="fa-solid fa-check"></i> Enregistrer
            </button>
            <a href="${pageContext.request.contextPath}/utilisateurs" class="btn-secondary">
                Annuler
            </a>
        </div>
    </form>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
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
    .rs-form-card {
        max-width: 640px;
        background: var(--bg-card, #ffffff);
        border: 1px solid var(--border-color, #e2e8f0);
        border-radius: 16px;
        padding: 28px;
        box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
    }
    .rs-field-group {
        display: flex;
        flex-direction: column;
        gap: 8px;
        margin-bottom: 20px;
    }
    .rs-field-group label {
        font-size: 0.88rem;
        font-weight: 600;
        color: var(--text-main, #1e293b);
        margin: 0;
    }
    .rs-field-group select,
    .rs-field-group input {
        width: 100%;
        height: 44px;
        padding: 0 14px;
        border-radius: 10px;
        border: 1px solid var(--border-color, #cbd5e1);
        background: var(--bg-body, #f8fafc);
        color: var(--text-main, #1e293b);
        font-size: 0.94rem;
        margin: 0;
        box-sizing: border-box;
        transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }
    .rs-field-group select:focus,
    .rs-field-group input:focus {
        outline: none;
        border-color: #ea580c;
        box-shadow: 0 0 0 3px rgba(234, 88, 12, 0.14);
    }
    .rs-form-actions {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-top: 26px;
        padding-top: 20px;
        border-top: 1px solid var(--border-color, #e2e8f0);
    }
    .rs-btn-secondary {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        height: 42px;
        padding: 0 18px;
        border-radius: 10px;
        background: #f1f5f9;
        color: #475569;
        font-weight: 600;
        font-size: 0.9rem;
        text-decoration: none;
        border: 1px solid #e2e8f0;
        transition: background 0.15s ease;
    }
    .rs-btn-secondary:hover {
        background: #e2e8f0;
        color: #1e293b;
    }
</style>

<div class="rs-page-header">
    <div class="rs-title-group">
        <div class="rs-icon-box">🍽️</div>
        <div>
            <h1>Nouvelle commande</h1>
            <p>Attribuer une table libre et sélectionner le premier plat à servir</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/commandes" class="rs-btn-secondary">← Retour aux commandes</a>
</div>

<div class="rs-form-card">
    <form method="post" action="${pageContext.request.contextPath}/commandes">
        <input type="hidden" name="action" value="create" />

        <div class="rs-field-group">
            <label for="tableId">Table disponible</label>
            <select id="tableId" name="tableId" required>
                <option value="">-- Choisir une table libre --</option>
                <c:forEach var="t" items="${tables}">
                    <option value="${t.id}">Table N° ${t.numero} (${t.capacite} places)</option>
                </c:forEach>
            </select>
        </div>

        <div class="rs-field-group">
            <label for="platId">Premier plat à commander</label>
            <select id="platId" name="platId" required>
                <option value="">-- Choisir un plat --</option>
                <c:forEach var="p" items="${plats}">
                    <c:if test="${p.disponible}">
                        <option value="${p.id}">${p.nom} (${p.categorie}) — ${p.prix} DH</option>
                    </c:if>
                </c:forEach>
            </select>
        </div>

        <div class="rs-field-group">
            <label for="quantite">Quantité</label>
            <input type="number" id="quantite" name="quantite" value="1" min="1" required />
        </div>

        <div class="rs-form-actions">
            <button type="submit" class="btn btn-primary">Créer la commande</button>
            <a href="${pageContext.request.contextPath}/commandes" class="rs-btn-secondary">Annuler</a>
        </div>
    </form>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp" />
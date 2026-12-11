<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resto Slice — Gestion de Restaurant</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body>

<c:if test="${not empty sessionScope.utilisateurConnecte}">
    <aside class="sidebar">
        <a href="${pageContext.request.contextPath}/dashboard" class="brand">
            <i class="fa-solid fa-pizza-slice"></i> Resto<span>Slice</span>
        </a>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/dashboard">
                <i class="fa-solid fa-chart-simple"></i> Tableau de bord
            </a>
            <a href="${pageContext.request.contextPath}/commandes">
                <i class="fa-regular fa-rectangle-list"></i> Commandes
            </a>
            <a href="${pageContext.request.contextPath}/plats">
                <i class="fa-solid fa-utensils"></i> Plats (Menu)
            </a>
            <a href="${pageContext.request.contextPath}/tables">
                <i class="fa-solid fa-chair"></i> Tables
            </a>
            <c:if test="${sessionScope.utilisateurConnecte.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/utilisateurs">
                    <i class="fa-solid fa-users"></i> Utilisateurs
                </a>
            </c:if>
        </nav>
        <div class="sidebar-footer">
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                <i class="fa-solid fa-arrow-right-from-bracket"></i> Déconnexion
            </a>
        </div>
    </aside>

    <div class="main-wrapper">
       <header class="topbar">
            <div class="topbar-title">Gestion de Restaurant</div>
            <div class="topbar-right">
                <button type="button" id="themeToggle" class="theme-toggle" onclick="toggleTheme()" title="Changer de thème">
                    <i class="fa-solid fa-moon"></i>
                </button>
                <div class="user-pill">
                    <div class="user-avatar">A</div>
                    <span>${sessionScope.utilisateurConnecte.nomComplet} (${sessionScope.utilisateurConnecte.role})</span>
                </div>
            </div>
        </header>
        <main class="content-area">
</c:if>
<script>
    const currentPath = window.location.pathname;
    document.querySelectorAll('.nav-links a').forEach(link => {
        if (currentPath.startsWith(link.getAttribute('href'))) {
            link.classList.add('active');
        }
    });
</script>
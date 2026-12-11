<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion — Resto Slice</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="login-page">
    <div class="login-card">
        <div class="login-logo">
            <div class="brand-badge">
                <i class="fa-solid fa-pizza-slice"></i>
            </div>
            <h1>Resto<span>Slice</span></h1>
            <p>Connectez-vous à votre espace de gestion</p>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="alert-error">
                <i class="fa-solid fa-circle-exclamation"></i> ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post" style="box-shadow:none; border:none; padding:0; margin:0;">
            <div class="form-group">
                <label for="login">Identifiant (Login)</label>
                <div class="input-icon-wrap">
                    <i class="fa-regular fa-user left-icon"></i>
                    <input type="text" id="login" name="login" placeholder="Ex: admin" value="${param.login}" required autofocus />
                </div>
            </div>

            <div class="form-group">
                <label for="motDePasse">Mot de passe</label>
                <div class="input-icon-wrap">
                    <i class="fa-solid fa-lock left-icon"></i>
                    <input type="password" id="motDePasse" name="motDePasse" placeholder="••••••••" required />
                    <i class="fa-regular fa-eye toggle-pwd" id="togglePwd" onclick="togglePassword()"></i>
                </div>
            </div>

            <button type="submit" class="btn-primary login-btn">
                <i class="fa-solid fa-right-to-bracket"></i> Se connecter
            </button>
        </form>
    </div>
</div>

<script>
    function togglePassword() {
        const pwd = document.getElementById('motDePasse');
        const icon = document.getElementById('togglePwd');
        if (pwd.type === 'password') {
            pwd.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            pwd.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }
</script>

</body>
</html>
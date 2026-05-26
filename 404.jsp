<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8"><title>404 - Page introuvable</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="min-height:100vh;">
    <div class="text-center">
        <i class="bi bi-exclamation-circle text-warning" style="font-size:5rem;"></i>
        <h1 class="display-1 fw-bold text-muted">404</h1>
        <h4 class="mb-3">Page introuvable</h4>
        <p class="text-muted mb-4">La page demandée n'existe pas.</p>
        <a href="${pageContext.request.contextPath}/produits" class="btn btn-primary">
            <i class="bi bi-house me-2"></i>Retour à la liste
        </a>
    </div>
</body>
</html>

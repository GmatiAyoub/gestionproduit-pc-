<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Détail Produit #${produit.idProduit}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root { --primary:#2c3e50; --accent:#3498db; --sidebar:230px; }
        body { background:#f4f6f9; font-family:'Segoe UI',sans-serif; }
        #sidebar { width:var(--sidebar); min-height:100vh; background:var(--primary); position:fixed; top:0; left:0; z-index:100; }
        .brand { padding:20px 16px; background:rgba(0,0,0,.2); color:#fff; font-size:1.05rem; font-weight:700; border-bottom:1px solid rgba(255,255,255,.1); }
        .nav-link { color:rgba(255,255,255,.7); padding:11px 18px; display:flex; align-items:center; gap:9px; transition:.2s; }
        .nav-link:hover,.nav-link.active { color:#fff; background:rgba(255,255,255,.13); border-left:4px solid var(--accent); }
        .sec-label { color:rgba(255,255,255,.35); font-size:.68rem; font-weight:700; text-transform:uppercase; letter-spacing:1px; padding:14px 18px 4px; }
        #content { margin-left:var(--sidebar); }
        #topbar { background:#fff; padding:11px 24px; box-shadow:0 2px 5px rgba(0,0,0,.07); display:flex; justify-content:space-between; align-items:center; }
        .wrapper { padding:24px; }
        .detail-card { border:none; border-radius:13px; box-shadow:0 2px 10px rgba(0,0,0,.06); max-width:600px; }
        .field-row { display:flex; align-items:center; gap:12px; padding:14px 0; border-bottom:1px solid var(--bs-border-color); }
        .field-row:last-child { border-bottom:none; }
        .field-label { min-width:150px; font-weight:500; color:#666; font-size:.9rem; }
        .field-value { font-size:1rem; color:#1a1a2e; font-weight:500; }
    </style>
</head>
<body>
<!-- SIDEBAR -->
<div id="sidebar">
    <div class="brand"><i class="bi bi-box-seam me-2"></i>Produits MVC</div>
    <nav>
        <div class="sec-label">Menu</div>
        <a href="${pageContext.request.contextPath}/produits" class="nav-link active">
            <i class="bi bi-list-ul"></i> Tous les produits
        </a>
        <a href="${pageContext.request.contextPath}/produits/new" class="nav-link">
            <i class="bi bi-plus-circle"></i> Ajouter un produit
        </a>
    </nav>
</div>

<!-- CONTENT -->
<div id="content">
    <div id="topbar">
        <h5 class="mb-0 fw-bold">Détail du Produit</h5>
        <small class="text-muted"><i class="bi bi-person-circle me-1"></i>Admin</small>
    </div>
    <div class="wrapper">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/produits">Produits</a>
                </li>
                <li class="breadcrumb-item active">Produit #${produit.idProduit}</li>
            </ol>
        </nav>

        <div class="card detail-card">
            <!-- En-tête avec le nom -->
            <div class="card-header bg-white py-3 d-flex align-items-center gap-3">
                <div style="width:48px;height:48px;border-radius:12px;background:#ebf5fb;display:flex;align-items:center;justify-content:center;font-size:1.5rem;color:#3498db;">
                    <i class="bi bi-box-seam-fill"></i>
                </div>
                <div>
                    <h6 class="mb-0 fw-bold">${produit.nomProduit}</h6>
                    <small class="text-muted">ID : ${produit.idProduit}</small>
                </div>
            </div>

            <div class="card-body px-4">
                <!-- ID -->
                <div class="field-row">
                    <span class="field-label"><i class="bi bi-hash text-primary me-2"></i>ID</span>
                    <span class="field-value">${produit.idProduit}</span>
                </div>
                <!-- Nom -->
                <div class="field-row">
                    <span class="field-label"><i class="bi bi-tag text-primary me-2"></i>Nom</span>
                    <span class="field-value">${produit.nomProduit}</span>
                </div>
                <!-- Prix -->
                <div class="field-row">
                    <span class="field-label"><i class="bi bi-currency-dollar text-primary me-2"></i>Prix</span>
                    <span class="field-value">
                        <span class="badge bg-success fs-6 fw-normal px-3">
                            <fmt:formatNumber value="${produit.prixProduit}" pattern="#,##0.000"/> DT
                        </span>
                    </span>
                </div>
                <!-- Date -->
                <div class="field-row">
                    <span class="field-label"><i class="bi bi-calendar3 text-primary me-2"></i>Date création</span>
                    <span class="field-value">
                        <fmt:formatDate value="${produit.dateCreation}" pattern="dd/MM/yyyy HH:mm"/>
                    </span>
                </div>
            </div>

            <!-- Actions -->
            <div class="card-footer bg-white border-top d-flex gap-2 py-3">
                <a href="${pageContext.request.contextPath}/produits/edit/${produit.idProduit}"
                   class="btn btn-warning">
                    <i class="bi bi-pencil-fill me-2"></i>Modifier
                </a>
                <a href="${pageContext.request.contextPath}/produits/delete/${produit.idProduit}"
                   class="btn btn-danger"
                   onclick="return confirm('Supprimer ce produit ?')">
                    <i class="bi bi-trash-fill me-2"></i>Supprimer
                </a>
                <a href="${pageContext.request.contextPath}/produits"
                   class="btn btn-outline-secondary ms-auto">
                    <i class="bi bi-arrow-left me-2"></i>Retour
                </a>
            </div>
        </div>

    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

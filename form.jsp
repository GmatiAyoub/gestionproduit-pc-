<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"    uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fmt"  uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} - Gestion Produits</title>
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
        .form-card { border:none; border-radius:13px; box-shadow:0 2px 10px rgba(0,0,0,.06); max-width:620px; }
        .form-label { font-weight:500; color:#555; }
        .form-control:focus,.form-select:focus { border-color:var(--accent); box-shadow:0 0 0 .2rem rgba(52,152,219,.15); }
        .field-icon { color:var(--accent); }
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
        <h5 class="mb-0 fw-bold">${pageTitle}</h5>
        <small class="text-muted"><i class="bi bi-person-circle me-1"></i>Admin</small>
    </div>
    <div class="wrapper">

        <!-- Fil d'Ariane -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/produits">Produits</a>
                </li>
                <li class="breadcrumb-item active">
                    ${isEdit ? 'Modifier' : 'Ajouter'}
                </li>
            </ol>
        </nav>

        <div class="card form-card">
            <div class="card-header bg-white border-bottom py-3">
                <h6 class="mb-0 fw-bold">
                    <i class="bi bi-box-seam me-2 text-primary"></i>${pageTitle}
                </h6>
            </div>
            <div class="card-body p-4">

                <%-- ACTION selon ajout ou modification --%>
                <c:set var="formAction"
                       value="${isEdit ?
                           pageContext.request.contextPath.concat('/produits/update') :
                           pageContext.request.contextPath.concat('/produits/save')}"/>

                <form:form method="POST" action="${formAction}" modelAttribute="produit">

                    <%-- ID caché pour la mise à jour --%>
                    <form:hidden path="idProduit"/>

                    <div class="row g-3">

                        <!-- Nom du produit -->
                        <div class="col-12">
                            <label class="form-label">
                                <i class="bi bi-tag field-icon me-1"></i>
                                Nom du Produit <span class="text-danger">*</span>
                            </label>
                            <form:input path="nomProduit"
                                        cssClass="form-control"
                                        placeholder="Ex: PC Dell, Clavier Logitech..."/>
                            <form:errors path="nomProduit"
                                         cssClass="text-danger small mt-1 d-block"
                                         element="span"/>
                        </div>

                        <!-- Prix -->
                        <div class="col-md-6">
                            <label class="form-label">
                                <i class="bi bi-currency-dollar field-icon me-1"></i>
                                Prix (DT) <span class="text-danger">*</span>
                            </label>
                            <div class="input-group">
                                <form:input path="prixProduit"
                                            type="number"
                                            cssClass="form-control"
                                            placeholder="0.000"
                                            step="0.001"
                                            min="0"/>
                                <span class="input-group-text">DT</span>
                            </div>
                            <form:errors path="prixProduit"
                                         cssClass="text-danger small mt-1 d-block"
                                         element="span"/>
                        </div>

                        <!-- Date de création -->
                        <div class="col-md-6">
                            <label class="form-label">
                                <i class="bi bi-calendar3 field-icon me-1"></i>
                                Date de Création <span class="text-danger">*</span>
                            </label>
                            <form:input path="dateCreation"
                                        type="date"
                                        cssClass="form-control"/>
                            <form:errors path="dateCreation"
                                         cssClass="text-danger small mt-1 d-block"
                                         element="span"/>
                        </div>

                    </div><!-- /row -->

                    <!-- Boutons -->
                    <div class="d-flex gap-3 mt-4 pt-3 border-top">
                        <button type="submit" class="btn btn-primary px-4">
                            <i class="bi bi-check-lg me-2"></i>
                            ${isEdit ? 'Enregistrer les modifications' : 'Ajouter le Produit'}
                        </button>
                        <a href="${pageContext.request.contextPath}/produits"
                           class="btn btn-outline-secondary px-4">
                            <i class="bi bi-arrow-left me-2"></i>Annuler
                        </a>
                    </div>

                </form:form>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

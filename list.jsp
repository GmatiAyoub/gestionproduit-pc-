<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - Gestion Produits</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root { --primary: #2c3e50; --accent: #3498db; --sidebar: 230px; }
        body { background: #f4f6f9; font-family: 'Segoe UI', sans-serif; }

        /* SIDEBAR */
        #sidebar {
            width: var(--sidebar); min-height: 100vh; background: var(--primary);
            position: fixed; top: 0; left: 0; z-index: 100;
        }
        .brand {
            padding: 20px 16px; background: rgba(0,0,0,.2); color: #fff;
            font-size: 1.05rem; font-weight: 700; border-bottom: 1px solid rgba(255,255,255,.1);
        }
        .nav-link {
            color: rgba(255,255,255,.7); padding: 11px 18px;
            display: flex; align-items: center; gap: 9px; transition: .2s;
        }
        .nav-link:hover, .nav-link.active {
            color: #fff; background: rgba(255,255,255,.13); border-left: 4px solid var(--accent);
        }
        .sec-label {
            color: rgba(255,255,255,.35); font-size: .68rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 1px; padding: 14px 18px 4px;
        }

        /* CONTENT */
        #content { margin-left: var(--sidebar); }
        #topbar {
            background: #fff; padding: 11px 24px; box-shadow: 0 2px 5px rgba(0,0,0,.07);
            display: flex; justify-content: space-between; align-items: center;
        }
        .wrapper { padding: 24px; }

        /* STATS */
        .stat-card {
            border: none; border-radius: 13px; box-shadow: 0 3px 12px rgba(0,0,0,.07);
            transition: .2s;
        }
        .stat-card:hover { transform: translateY(-3px); }
        .stat-icon {
            width: 50px; height: 50px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center; font-size: 1.5rem;
        }

        /* TABLE */
        .table-card {
            border: none; border-radius: 13px;
            box-shadow: 0 2px 10px rgba(0,0,0,.06); overflow: hidden;
        }
        .table thead th { background: var(--primary); color: #fff; border: none; font-weight: 600; }
        .table tbody tr:hover { background: #f0f4ff; }

        /* SEARCH */
        .search-group .form-control:focus { border-color: var(--accent); box-shadow: none; }

        /* ACTION BTN */
        .btn-act { padding: 3px 9px; font-size: .82rem; }
    </style>
</head>
<body>

<!-- ======== SIDEBAR ======== -->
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

<!-- ======== CONTENT ======== -->
<div id="content">
    <!-- TOPBAR -->
    <div id="topbar">
        <h5 class="mb-0 fw-bold">${pageTitle}</h5>
        <small class="text-muted"><i class="bi bi-person-circle me-1"></i>Admin</small>
    </div>

    <div class="wrapper">

        <!-- MESSAGES FLASH -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show mb-3">
                <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show mb-3">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- STAT CARD -->
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon" style="background:#ebf5fb; color:#3498db;">
                            <i class="bi bi-box-seam-fill"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Total Produits</div>
                            <div class="fw-bold fs-2">${totalProduits}</div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-8">
                <!-- RECHERCHE -->
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center">
                        <form method="GET"
                              action="${pageContext.request.contextPath}/produits/search"
                              class="d-flex gap-2 w-100 search-group">
                            <input type="text" name="keyword" value="${keyword}"
                                   class="form-control" placeholder="Rechercher par nom...">
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-search me-1"></i>Chercher
                            </button>
                            <c:if test="${not empty keyword}">
                                <a href="${pageContext.request.contextPath}/produits"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-x-lg"></i>
                                </a>
                            </c:if>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- BOUTON AJOUT + COMPTEUR -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <c:choose>
                <c:when test="${not empty keyword}">
                    <span class="text-muted">
                        <b>${produits.size()}</b> résultat(s) pour "<b>${keyword}</b>"
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="text-muted">${produits.size()} produit(s) en base</span>
                </c:otherwise>
            </c:choose>
            <a href="${pageContext.request.contextPath}/produits/new"
               class="btn btn-primary">
                <i class="bi bi-plus-lg me-2"></i>Ajouter un Produit
            </a>
        </div>

        <!-- TABLE DES PRODUITS -->
        <div class="card table-card">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead>
                            <tr>
                                <th style="width:60px">#ID</th>
                                <th>Nom du Produit</th>
                                <th style="width:160px">Prix (DT)</th>
                                <th style="width:180px">Date de Création</th>
                                <th class="text-center" style="width:150px">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty produits}">
                                    <tr>
                                        <td colspan="5" class="text-center text-muted py-5">
                                            <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                            <c:choose>
                                                <c:when test="${not empty keyword}">
                                                    Aucun produit trouvé pour "<b>${keyword}</b>"
                                                </c:when>
                                                <c:otherwise>
                                                    Aucun produit enregistré
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="p" items="${produits}">
                                        <tr>
                                            <td class="text-muted small fw-bold">${p.idProduit}</td>
                                            <td>
                                                <i class="bi bi-box text-primary me-2"></i>
                                                <strong>${p.nomProduit}</strong>
                                            </td>
                                            <td>
                                                <span class="badge bg-success fs-6 fw-normal">
                                                    <fmt:formatNumber value="${p.prixProduit}"
                                                                      pattern="#,##0.000"/> DT
                                                </span>
                                            </td>
                                            <td class="text-muted small">
                                                <i class="bi bi-calendar3 me-1"></i>
                                                <fmt:formatDate value="${p.dateCreation}"
                                                                pattern="dd/MM/yyyy"/>
                                            </td>
                                            <td class="text-center">
                                                <!-- VOIR -->
                                                <a href="${pageContext.request.contextPath}/produits/view/${p.idProduit}"
                                                   class="btn btn-info btn-act me-1" title="Voir">
                                                    <i class="bi bi-eye-fill"></i>
                                                </a>
                                                <!-- MODIFIER -->
                                                <a href="${pageContext.request.contextPath}/produits/edit/${p.idProduit}"
                                                   class="btn btn-warning btn-act me-1" title="Modifier">
                                                    <i class="bi bi-pencil-fill"></i>
                                                </a>
                                                <!-- SUPPRIMER -->
                                                <a href="${pageContext.request.contextPath}/produits/delete/${p.idProduit}"
                                                   class="btn btn-danger btn-act" title="Supprimer"
                                                   onclick="return confirm('Supprimer le produit ${p.nomProduit} ?')">
                                                    <i class="bi bi-trash-fill"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div><!-- /wrapper -->
</div><!-- /content -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

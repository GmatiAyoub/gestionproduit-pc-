package com.example.produits.controller;

import com.example.produits.entity.Produit;
import com.example.produits.service.ProduitService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Date;
import java.util.List;

/**
 * Contrôleur MVC pour la gestion des Produits.
 *
 * Ce contrôleur expose les mêmes opérations que les tests JUnit
 * du projet existant (testCreate, testFind, testUpdate, testDelete)
 * mais via des URLs HTTP + vues JSP.
 *
 * Routes :
 *   GET  /produits          → liste de tous les produits
 *   GET  /produits/new      → formulaire d'ajout
 *   POST /produits/save     → sauvegarder (saveProduit)
 *   GET  /produits/edit/{id}→ formulaire de modification
 *   POST /produits/update   → mettre à jour (updateProduit)
 *   GET  /produits/delete/{id} → supprimer (deleteProduitById)
 *   GET  /produits/view/{id}   → détail d'un produit (getProduit)
 *   GET  /produits/search   → recherche par nom
 */
@Controller
@RequestMapping("/produits")
public class ProduitController {

    @Autowired
    private ProduitService produitService;

    /* ==========================================================
       1. LISTE — équivalent de testFindAllProduits()
       ========================================================== */
    @GetMapping
    public String listProduits(Model model) {
        List<Produit> produits = produitService.getAllProduits();  // ← getAllProduits()
        model.addAttribute("produits",       produits);
        model.addAttribute("totalProduits",  produitService.countProduits());
        model.addAttribute("pageTitle",      "Liste des Produits");
        model.addAttribute("currentPage",    "list");
        return "produit/list";
    }

    /* ==========================================================
       2. FORMULAIRE AJOUT
       ========================================================== */
    @GetMapping("/new")
    public String showAddForm(Model model) {
        Produit produit = new Produit();
        produit.setDateCreation(new Date());  // pré-remplir la date du jour
        model.addAttribute("produit",    produit);
        model.addAttribute("pageTitle",  "Ajouter un Produit");
        model.addAttribute("currentPage","list");
        model.addAttribute("isEdit",     false);
        return "produit/form";
    }

    /* ==========================================================
       3. SAUVEGARDER — équivalent de testCreateProduit()
       ========================================================== */
    @PostMapping("/save")
    public String saveProduit(@Valid @ModelAttribute("produit") Produit produit,
                               BindingResult bindingResult,
                               Model model,
                               RedirectAttributes redirectAttributes) {

        if (bindingResult.hasErrors()) {
            model.addAttribute("pageTitle",  "Ajouter un Produit");
            model.addAttribute("isEdit",     false);
            model.addAttribute("currentPage","list");
            return "produit/form";
        }

        produitService.saveProduit(produit);  // ← saveProduit() du service existant
        redirectAttributes.addFlashAttribute("successMessage",
            "Produit \"" + produit.getNomProduit() + "\" ajouté avec succès !");
        return "redirect:/produits";
    }

    /* ==========================================================
       4. FORMULAIRE MODIFICATION — équivalent de testFindProduit()
       ========================================================== */
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model,
                               RedirectAttributes redirectAttributes) {
        Produit produit = produitService.getProduit(id);  // ← getProduit(id)
        if (produit == null) {
            redirectAttributes.addFlashAttribute("errorMessage",
                "Produit introuvable avec l'ID : " + id);
            return "redirect:/produits";
        }
        model.addAttribute("produit",    produit);
        model.addAttribute("pageTitle",  "Modifier le Produit");
        model.addAttribute("currentPage","list");
        model.addAttribute("isEdit",     true);
        return "produit/form";
    }

    /* ==========================================================
       5. METTRE À JOUR — équivalent de testUpdateProduit()
       ========================================================== */
    @PostMapping("/update")
    public String updateProduit(@Valid @ModelAttribute("produit") Produit produit,
                                 BindingResult bindingResult,
                                 Model model,
                                 RedirectAttributes redirectAttributes) {

        if (bindingResult.hasErrors()) {
            model.addAttribute("pageTitle",  "Modifier le Produit");
            model.addAttribute("isEdit",     true);
            model.addAttribute("currentPage","list");
            return "produit/form";
        }

        produitService.updateProduit(produit);  // ← updateProduit() du service existant
        redirectAttributes.addFlashAttribute("successMessage",
            "Produit \"" + produit.getNomProduit() + "\" modifié avec succès !");
        return "redirect:/produits";
    }

    /* ==========================================================
       6. SUPPRIMER — équivalent de testDeleteProduit()
       ========================================================== */
    @GetMapping("/delete/{id}")
    public String deleteProduit(@PathVariable Long id,
                                 RedirectAttributes redirectAttributes) {
        Produit produit = produitService.getProduit(id);
        if (produit != null) {
            produitService.deleteProduitById(id);  // ← deleteProduitById() du service existant
            redirectAttributes.addFlashAttribute("successMessage",
                "Produit \"" + produit.getNomProduit() + "\" supprimé avec succès !");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage",
                "Produit introuvable avec l'ID : " + id);
        }
        return "redirect:/produits";
    }

    /* ==========================================================
       7. DÉTAIL — voir un produit par ID
       ========================================================== */
    @GetMapping("/view/{id}")
    public String viewProduit(@PathVariable Long id, Model model,
                              RedirectAttributes redirectAttributes) {
        Produit produit = produitService.getProduit(id);  // ← getProduit(id)
        if (produit == null) {
            redirectAttributes.addFlashAttribute("errorMessage",
                "Produit introuvable avec l'ID : " + id);
            return "redirect:/produits";
        }
        model.addAttribute("produit",    produit);
        model.addAttribute("pageTitle",  "Détail du Produit");
        model.addAttribute("currentPage","list");
        return "produit/detail";
    }

    /* ==========================================================
       8. RECHERCHE par nom
       ========================================================== */
    @GetMapping("/search")
    public String searchProduits(@RequestParam(value = "keyword", defaultValue = "") String keyword,
                                  Model model) {
        List<Produit> produits = keyword.isEmpty()
            ? produitService.getAllProduits()
            : produitService.searchByNom(keyword);

        model.addAttribute("produits",      produits);
        model.addAttribute("keyword",       keyword);
        model.addAttribute("totalProduits", produits.size());
        model.addAttribute("pageTitle",     "Recherche : " + keyword);
        model.addAttribute("currentPage",   "list");
        return "produit/list";
    }
}

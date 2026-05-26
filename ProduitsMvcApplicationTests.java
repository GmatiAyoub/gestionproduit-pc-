package com.example.produits;

import com.example.produits.entity.Produit;
import com.example.produits.repository.ProduitRepository;
import com.example.produits.service.ProduitService;
import org.junit.jupiter.api.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.Date;
import java.util.List;

/**
 * Tests JUnit — reproduit exactement les tests du projet existant
 * (Produits1ApplicationTests.java + Produits1ApplicationTests1.java)
 *
 * Opérations testées :
 *   1. saveProduit   (testCreateProduit)
 *   2. getProduit    (testFindProduit)
 *   3. updateProduit (testUpdateProduit)
 *   4. getAllProduits (testFindAllProduits)
 *   5. deleteProduit (testDeleteProduit)
 */
@SpringBootTest
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
class ProduitsMvcApplicationTests {

    @Autowired
    private ProduitService produitService;

    @Autowired
    private ProduitRepository produitRepository;

    /* ===== Test 1 : Création ===== */
    @Test
    @Order(1)
    public void testCreateProduit() {
        Produit prod = new Produit("PC Dell MVC", 2200.500, new Date());
        produitService.saveProduit(prod);
        System.out.println("✅ Produit créé : " + prod);
    }

    /* ===== Test 2 : Recherche par ID ===== */
    @Test
    @Order(2)
    public void testFindProduit() {
        // Récupère le premier produit en base
        List<Produit> all = produitService.getAllProduits();
        if (!all.isEmpty()) {
            Long id = all.get(0).getIdProduit();
            Produit p = produitService.getProduit(id);
            System.out.println("✅ Produit trouvé via Service : " + p);
        } else {
            System.out.println("⚠ Aucun produit en base");
        }
    }

    /* ===== Test 3 : Mise à jour ===== */
    @Test
    @Order(3)
    public void testUpdateProduit() {
        List<Produit> all = produitService.getAllProduits();
        if (!all.isEmpty()) {
            Produit p = all.get(0);
            p.setPrixProduit(1500.0);
            produitService.updateProduit(p);
            System.out.println("✅ Produit mis à jour : " + p);
        }
    }

    /* ===== Test 4 : Liste complète ===== */
    @Test
    @Order(4)
    public void testFindAllProduits() {
        List<Produit> produits = produitService.getAllProduits();
        System.out.println("✅ Nombre total de produits : " + produits.size());
        produits.forEach(p -> System.out.println("   → " + p));
    }

    /* ===== Test 5 : Suppression ===== */
    @Test
    @Order(5)
    public void testDeleteProduit() {
        List<Produit> all = produitService.getAllProduits();
        if (!all.isEmpty()) {
            Long id = all.get(0).getIdProduit();
            produitService.deleteProduitById(id);
            System.out.println("✅ Produit ID=" + id + " supprimé !");
        }
    }

    /* ===== Test Repository direct (comme Produits1ApplicationTests) ===== */
    @Test
    @Order(6)
    public void testRepositoryDirect() {
        Produit prod = new Produit("PC Asus MVC", 5000.500, new Date());
        produitRepository.save(prod);
        System.out.println("✅ Produit créé via Repository : " + prod);
    }
}

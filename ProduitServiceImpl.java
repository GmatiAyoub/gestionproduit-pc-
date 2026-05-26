package com.example.produits.service.impl;

import com.example.produits.entity.Produit;
import com.example.produits.repository.ProduitRepository;
import com.example.produits.service.ProduitService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Implémentation du service Produit.
 * Logique identique au ProduitServiceImpl.java du projet existant.
 *
 * Toutes les opérations délèguent au ProduitRepository
 * (qui hérite de JpaRepository → save, findById, findAll, delete, deleteById).
 */
@Service
@Transactional
public class ProduitServiceImpl implements ProduitService {

    /* Injection du Repository — identique au projet existant */
    @Autowired
    private ProduitRepository produitRepository;

    /* ===== CRUD identique au projet existant ===== */

    @Override
    public Produit saveProduit(Produit p) {
        // JpaRepository.save() → INSERT si id null
        return produitRepository.save(p);
    }

    @Override
    public Produit updateProduit(Produit p) {
        // JpaRepository.save() → UPDATE si id existe déjà
        return produitRepository.save(p);
    }

    @Override
    public void deleteProduit(Produit p) {
        produitRepository.delete(p);
    }

    @Override
    public void deleteProduitById(Long id) {
        produitRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public Produit getProduit(Long id) {
        // orElse(null) — identique au projet existant
        return produitRepository.findById(id).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Produit> getAllProduits() {
        return produitRepository.findAll();
    }

    /* ===== Méthodes supplémentaires MVC ===== */

    @Override
    @Transactional(readOnly = true)
    public long countProduits() {
        return produitRepository.count();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Produit> searchByNom(String keyword) {
        return produitRepository.searchByNom(keyword);
    }
}

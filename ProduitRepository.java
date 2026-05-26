package com.example.produits.repository;

import com.example.produits.entity.Produit;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

/**
 * Repository JPA pour Produit.
 * Reproduit exactement les opérations du ProduitRepository existant
 * (save, findById, findAll, delete, deleteById)
 * + méthodes de recherche supplémentaires pour le MVC.
 */
@Repository
public interface ProduitRepository extends JpaRepository<Produit, Long> {

    /* Recherche par nom (pour la barre de recherche MVC) */
    @Query("SELECT p FROM Produit p WHERE LOWER(p.nomProduit) LIKE LOWER(CONCAT('%', :keyword, '%'))")
    List<Produit> searchByNom(@Param("keyword") String keyword);

    /* Recherche par prix maximum */
    List<Produit> findByPrixProduitLessThanEqual(Double prixMax);

    /* Tri par prix croissant */
    List<Produit> findAllByOrderByPrixProduitAsc();
}

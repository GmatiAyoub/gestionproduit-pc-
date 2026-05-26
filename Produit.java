package com.example.produits.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import org.springframework.format.annotation.DateTimeFormat;
import java.util.Date;

/**
 * Entité JPA Produit — identique à produit1.java du projet existant,
 * mais avec conventions de nommage Java standard + validation.
 *
 * Champs identiques :
 *   idProduit, nomProduit, prixProduit, dateCreation
 */
@Entity
@Table(name = "produit1")   // ← même table que le projet existant
public class Produit {

    /* ===== CLÉ PRIMAIRE ===== */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_produit")
    private Long idProduit;

    /* ===== CHAMPS ===== */
    @NotBlank(message = "Le nom du produit est obligatoire")
    @Size(min = 2, max = 100, message = "Le nom doit contenir entre 2 et 100 caractères")
    @Column(name = "nom_produit", nullable = false, length = 100)
    private String nomProduit;

    @NotNull(message = "Le prix est obligatoire")
    @Positive(message = "Le prix doit être positif")
    @Column(name = "prix_produit", nullable = false)
    private Double prixProduit;

    @NotNull(message = "La date de création est obligatoire")
    @Temporal(TemporalType.TIMESTAMP)
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @Column(name = "date_creation")
    private Date dateCreation;

    /* ===== CONSTRUCTEURS ===== */
    public Produit() {}

    public Produit(String nomProduit, Double prixProduit, Date dateCreation) {
        this.nomProduit    = nomProduit;
        this.prixProduit   = prixProduit;
        this.dateCreation  = dateCreation;
    }

    /* ===== GETTERS / SETTERS ===== */
    public Long getIdProduit()               { return idProduit; }
    public void setIdProduit(Long id)        { this.idProduit = id; }

    public String getNomProduit()            { return nomProduit; }
    public void setNomProduit(String nom)    { this.nomProduit = nom; }

    public Double getPrixProduit()           { return prixProduit; }
    public void setPrixProduit(Double prix)  { this.prixProduit = prix; }

    public Date getDateCreation()            { return dateCreation; }
    public void setDateCreation(Date date)   { this.dateCreation = date; }

    @Override
    public String toString() {
        return "Produit{id=" + idProduit +
               ", nom='" + nomProduit + '\'' +
               ", prix=" + prixProduit +
               ", date=" + dateCreation + '}';
    }
}

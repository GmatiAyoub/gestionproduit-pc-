package com.example.produits;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * Point d'entrée Spring Boot — Gestion des Produits MVC.
 *
 * Comparaison avec le projet existant (Produits1Application) :
 *   ✅ Même @SpringBootApplication
 *   ✅ Même structure de packages
 *   ✅ Pas besoin de @EntityScan / @EnableJpaRepositories
 *      car tout est dans le même package racine com.example.produits
 *
 * URL : http://localhost:8080/produits
 */
@SpringBootApplication
public class ProduitsMvcApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(ProduitsMvcApplication.class, args);
    }

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(ProduitsMvcApplication.class);
    }
}

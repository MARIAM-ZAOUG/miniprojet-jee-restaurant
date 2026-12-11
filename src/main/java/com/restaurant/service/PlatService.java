package com.restaurant.service;

import java.util.List;
import com.restaurant.model.Plat;

public interface PlatService {
    List<Plat> listerTout() throws MetierException;
    List<Plat> rechercher(String motCle, String categorie) throws MetierException;
    Plat trouverParId(int id) throws MetierException;
    void enregistrer(Plat plat) throws MetierException;
    void supprimer(int id) throws MetierException;
}
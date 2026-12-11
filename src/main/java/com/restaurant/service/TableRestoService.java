package com.restaurant.service;

import java.util.List;
import com.restaurant.model.TableResto;

public interface TableRestoService {
    List<TableResto> listerTout() throws MetierException;
    List<TableResto> rechercher(Integer numero, String statut) throws MetierException;
    TableResto trouverParId(int id) throws MetierException;
    void enregistrer(TableResto table) throws MetierException;
    void supprimer(int id) throws MetierException;
}
package com.restaurant.dao;

import java.util.List;
import com.restaurant.model.Utilisateur;

public interface UtilisateurDAO {
    List<Utilisateur> findAll() throws Exception;
    Utilisateur findById(int id) throws Exception;
    Utilisateur findByLoginAndPassword(String login, String motDePasse) throws Exception;
    boolean existsByLogin(String login, int excludeId) throws Exception;
    void save(Utilisateur utilisateur) throws Exception;
    void update(Utilisateur utilisateur) throws Exception;
    void delete(int id) throws Exception;
}
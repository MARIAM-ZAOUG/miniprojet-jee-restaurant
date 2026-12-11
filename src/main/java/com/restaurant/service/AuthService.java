package com.restaurant.service;

import com.restaurant.model.Utilisateur;

public interface AuthService {
    Utilisateur connecter(String login, String motDePasse) throws MetierException;
}
package com.restaurant.dao;

import java.util.List;
import com.restaurant.model.Plat;

public interface PlatDAO {
    List<Plat> findAll() throws Exception;
    List<Plat> search(String motCle, String categorie) throws Exception;
    Plat findById(int id) throws Exception;
    boolean existsByNom(String nom, int excludeId) throws Exception;
    void save(Plat plat) throws Exception;
    void update(Plat plat) throws Exception;
    void delete(int id) throws Exception;
}
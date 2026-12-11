package com.restaurant.dao;

import java.util.List;
import com.restaurant.model.TableResto;

public interface TableRestoDAO {
    List<TableResto> findAll() throws Exception;
    List<TableResto> search(Integer numero, String statut) throws Exception;
    TableResto findById(int id) throws Exception;
    boolean existsByNumero(int numero, int excludeId) throws Exception;
    void save(TableResto table) throws Exception;
    void update(TableResto table) throws Exception;
    void updateStatut(int id, String statut) throws Exception;
    void delete(int id) throws Exception;
}
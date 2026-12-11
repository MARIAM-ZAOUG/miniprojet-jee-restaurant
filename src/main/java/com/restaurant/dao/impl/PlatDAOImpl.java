package com.restaurant.dao.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.restaurant.dao.PlatDAO;
import com.restaurant.model.Plat;
import com.restaurant.util.DBConnection;

public class PlatDAOImpl implements PlatDAO {

    @Override
    public List<Plat> findAll() throws Exception {
        return search(null, null);
    }

    @Override
    public List<Plat> search(String motCle, String categorie) throws Exception {
        List<Plat> liste = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT id, nom, categorie, prix, disponible FROM plat WHERE 1=1 ");
        if (motCle != null && !motCle.isEmpty()) sql.append("AND nom LIKE ? ");
        if (categorie != null && !categorie.isEmpty()) sql.append("AND categorie = ? ");
        sql.append("ORDER BY categorie, nom");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (motCle != null && !motCle.isEmpty()) ps.setString(idx++, "%" + motCle + "%");
            if (categorie != null && !categorie.isEmpty()) ps.setString(idx++, categorie);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(map(rs));
            }
        }
        return liste;
    }

    @Override
    public Plat findById(int id) throws Exception {
        String sql = "SELECT id, nom, categorie, prix, disponible FROM plat WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        }
        return null;
    }

    @Override
    public boolean existsByNom(String nom, int excludeId) throws Exception {
        String sql = "SELECT COUNT(*) FROM plat WHERE nom = ? AND id <> ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nom);
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    @Override
    public void save(Plat p) throws Exception {
        String sql = "INSERT INTO plat (nom, categorie, prix, disponible) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getNom());
            ps.setString(2, p.getCategorie());
            ps.setDouble(3, p.getPrix());
            ps.setBoolean(4, p.isDisponible());
            ps.executeUpdate();
        }
    }

    @Override
    public void update(Plat p) throws Exception {
        String sql = "UPDATE plat SET nom = ?, categorie = ?, prix = ?, disponible = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getNom());
            ps.setString(2, p.getCategorie());
            ps.setDouble(3, p.getPrix());
            ps.setBoolean(4, p.isDisponible());
            ps.setInt(5, p.getId());
            ps.executeUpdate();
        }
    }

    @Override
    public void delete(int id) throws Exception {
        String sql = "DELETE FROM plat WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private Plat map(ResultSet rs) throws SQLException {
        return new Plat(rs.getInt("id"), rs.getString("nom"), rs.getString("categorie"), rs.getDouble("prix"), rs.getBoolean("disponible"));
    }
}
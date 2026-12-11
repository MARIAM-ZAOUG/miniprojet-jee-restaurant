package com.restaurant.dao.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.restaurant.dao.UtilisateurDAO;
import com.restaurant.model.Utilisateur;
import com.restaurant.util.DBConnection;

public class UtilisateurDAOImpl implements UtilisateurDAO {

    @Override
    public List<Utilisateur> findAll() throws Exception {
        List<Utilisateur> liste = new ArrayList<>();
        String sql = "SELECT id, nom_complet, login, mot_de_passe, role FROM utilisateur ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(map(rs));
            }
        }
        return liste;
    }

    @Override
    public Utilisateur findById(int id) throws Exception {
        String sql = "SELECT id, nom_complet, login, mot_de_passe, role FROM utilisateur WHERE id = ?";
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
    public Utilisateur findByLoginAndPassword(String login, String motDePasse) throws Exception {
        String sql = "SELECT id, nom_complet, login, mot_de_passe, role FROM utilisateur WHERE login = ? AND mot_de_passe = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, login);
            ps.setString(2, motDePasse);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        }
        return null;
    }

    @Override
    public boolean existsByLogin(String login, int excludeId) throws Exception {
        String sql = "SELECT COUNT(*) FROM utilisateur WHERE login = ? AND id <> ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, login);
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    @Override
    public void save(Utilisateur u) throws Exception {
        String sql = "INSERT INTO utilisateur (nom_complet, login, mot_de_passe, role) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, u.getNomComplet());
            ps.setString(2, u.getLogin());
            ps.setString(3, u.getMotDePasse());
            ps.setString(4, u.getRole());
            ps.executeUpdate();
        }
    }

    @Override
    public void update(Utilisateur u) throws Exception {
        String sql = "UPDATE utilisateur SET nom_complet = ?, login = ?, mot_de_passe = ?, role = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, u.getNomComplet());
            ps.setString(2, u.getLogin());
            ps.setString(3, u.getMotDePasse());
            ps.setString(4, u.getRole());
            ps.setInt(5, u.getId());
            ps.executeUpdate();
        }
    }

    @Override
    public void delete(int id) throws Exception {
        String sql = "DELETE FROM utilisateur WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private Utilisateur map(ResultSet rs) throws SQLException {
        return new Utilisateur(
            rs.getInt("id"),
            rs.getString("nom_complet"),
            rs.getString("login"),
            rs.getString("mot_de_passe"),
            rs.getString("role")
        );
    }
}
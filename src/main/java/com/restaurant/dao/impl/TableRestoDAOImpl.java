package com.restaurant.dao.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.restaurant.dao.TableRestoDAO;
import com.restaurant.model.TableResto;
import com.restaurant.util.DBConnection;

public class TableRestoDAOImpl implements TableRestoDAO {

    @Override
    public List<TableResto> findAll() throws Exception {
        return search(null, null);
    }

    @Override
    public List<TableResto> search(Integer numero, String statut) throws Exception {
        List<TableResto> liste = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT id, numero, capacite, statut FROM table_resto WHERE 1=1 ");
        if (numero != null) sql.append("AND numero = ? ");
        if (statut != null && !statut.isEmpty()) sql.append("AND statut = ? ");
        sql.append("ORDER BY numero ASC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (numero != null) ps.setInt(idx++, numero);
            if (statut != null && !statut.isEmpty()) ps.setString(idx++, statut);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(map(rs));
            }
        }
        return liste;
    }

    @Override
    public TableResto findById(int id) throws Exception {
        String sql = "SELECT id, numero, capacite, statut FROM table_resto WHERE id = ?";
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
    public boolean existsByNumero(int numero, int excludeId) throws Exception {
        String sql = "SELECT COUNT(*) FROM table_resto WHERE numero = ? AND id <> ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, numero);
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    @Override
    public void save(TableResto t) throws Exception {
        String sql = "INSERT INTO table_resto (numero, capacite, statut) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, t.getNumero());
            ps.setInt(2, t.getCapacite());
            ps.setString(3, t.getStatut() != null ? t.getStatut() : "LIBRE");
            ps.executeUpdate();
        }
    }

    @Override
    public void update(TableResto t) throws Exception {
        String sql = "UPDATE table_resto SET numero = ?, capacite = ?, statut = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, t.getNumero());
            ps.setInt(2, t.getCapacite());
            ps.setString(3, t.getStatut());
            ps.setInt(4, t.getId());
            ps.executeUpdate();
        }
    }

    @Override
    public void updateStatut(int id, String statut) throws Exception {
        String sql = "UPDATE table_resto SET statut = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }

    @Override
    public void delete(int id) throws Exception {
        String sql = "DELETE FROM table_resto WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private TableResto map(ResultSet rs) throws SQLException {
        return new TableResto(rs.getInt("id"), rs.getInt("numero"), rs.getInt("capacite"), rs.getString("statut"));
    }
}
package com.restaurant.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.restaurant.dao.CommandeDAO;
import com.restaurant.model.Commande;
import com.restaurant.model.LigneCommande;
import com.restaurant.util.DBConnection;

public class CommandeDAOImpl implements CommandeDAO {

    @Override
    public List<Commande> findAll() throws Exception {
        return search(null, null);
    }

    @Override
    public List<Commande> search(String statut, Integer numeroTable) throws Exception {
        List<Commande> liste = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT c.id, c.date_commande, c.statut, c.total, c.table_id, t.numero AS numero_table, " +
            "c.utilisateur_id, u.nom_complet AS nom_serveur " +
            "FROM commande c " +
            "JOIN table_resto t ON c.table_id = t.id " +
            "JOIN utilisateur u ON c.utilisateur_id = u.id WHERE 1=1 "
        );

        if (statut != null && !statut.isEmpty()) {
            sql.append("AND c.statut = ? ");
        }
        if (numeroTable != null) {
            sql.append("AND t.numero = ? ");
        }
        sql.append("ORDER BY c.date_commande DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int index = 1;
            if (statut != null && !statut.isEmpty()) {
                ps.setString(index++, statut);
            }
            if (numeroTable != null) {
                ps.setInt(index++, numeroTable);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    liste.add(mapCommande(rs));
                }
            }
        }
        return liste;
    }

    @Override
    public Commande findById(int id) throws Exception {
        String sqlCommande =
            "SELECT c.id, c.date_commande, c.statut, c.total, c.table_id, t.numero AS numero_table, " +
            "c.utilisateur_id, u.nom_complet AS nom_serveur " +
            "FROM commande c " +
            "JOIN table_resto t ON c.table_id = t.id " +
            "JOIN utilisateur u ON c.utilisateur_id = u.id " +
            "WHERE c.id = ?";

        String sqlLignes =
            "SELECT lc.id, lc.commande_id, lc.plat_id, p.nom AS nom_plat, lc.quantite, lc.prix_unitaire " +
            "FROM ligne_commande lc " +
            "JOIN plat p ON lc.plat_id = p.id " +
            "WHERE lc.commande_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement psCmd = conn.prepareStatement(sqlCommande)) {

            psCmd.setInt(1, id);
            Commande commande = null;

            try (ResultSet rs = psCmd.executeQuery()) {
                if (rs.next()) {
                    commande = mapCommande(rs);
                }
            }

            if (commande != null) {
                try (PreparedStatement psLignes = conn.prepareStatement(sqlLignes)) {
                    psLignes.setInt(1, id);
                    try (ResultSet rsLignes = psLignes.executeQuery()) {
                        while (rsLignes.next()) {
                            LigneCommande ligne = new LigneCommande();
                            ligne.setId(rsLignes.getInt("id"));
                            ligne.setCommandeId(rsLignes.getInt("commande_id"));
                            ligne.setPlatId(rsLignes.getInt("plat_id"));
                            ligne.setNomPlat(rsLignes.getString("nom_plat"));
                            ligne.setQuantite(rsLignes.getInt("quantite"));
                            ligne.setPrixUnitaire(rsLignes.getDouble("prix_unitaire"));
                            commande.getLignes().add(ligne);
                        }
                    }
                }
            }
            return commande;
        }
    }

    @Override
    public int creerCommandeAvecLignes(Commande commande) throws Exception {
        String sqlInsertCmd = "INSERT INTO commande (date_commande, statut, total, table_id, utilisateur_id) VALUES (?, ?, ?, ?, ?)";
        String sqlInsertLigne = "INSERT INTO ligne_commande (commande_id, plat_id, quantite, prix_unitaire) VALUES (?, ?, ?, ?)";
        String sqlUpdateTable = "UPDATE table_resto SET statut = 'OCCUPEE' WHERE id = ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            int commandeId;
            try (PreparedStatement psCmd = conn.prepareStatement(sqlInsertCmd, Statement.RETURN_GENERATED_KEYS)) {
                psCmd.setTimestamp(1, Timestamp.valueOf(commande.getDateCommande()));
                psCmd.setString(2, commande.getStatut());
                psCmd.setDouble(3, commande.getTotal());
                psCmd.setInt(4, commande.getTableId());
                psCmd.setInt(5, commande.getUtilisateurId());
                psCmd.executeUpdate();

                try (ResultSet keys = psCmd.getGeneratedKeys()) {
                    if (keys.next()) {
                        commandeId = keys.getInt(1);
                    } else {
                        throw new SQLException("Échec de récupération de l'ID de la commande.");
                    }
                }
            }

            try (PreparedStatement psLigne = conn.prepareStatement(sqlInsertLigne)) {
                for (LigneCommande ligne : commande.getLignes()) {
                    psLigne.setInt(1, commandeId);
                    psLigne.setInt(2, ligne.getPlatId());
                    psLigne.setInt(3, ligne.getQuantite());
                    psLigne.setDouble(4, ligne.getPrixUnitaire());
                    psLigne.executeUpdate();
                }
            }

            try (PreparedStatement psTable = conn.prepareStatement(sqlUpdateTable)) {
                psTable.setInt(1, commande.getTableId());
                psTable.executeUpdate();
            }

            conn.commit();
            return commandeId;

        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    @Override
    public void ajouterOuMettreAJourLigne(int commandeId, LigneCommande ligne) throws Exception {
        String sqlUpsert =
            "INSERT INTO ligne_commande (commande_id, plat_id, quantite, prix_unitaire) " +
            "VALUES (?, ?, ?, ?) " +
            "ON DUPLICATE KEY UPDATE quantite = quantite + VALUES(quantite), prix_unitaire = VALUES(prix_unitaire)";
        String sqlRecalculTotal =
            "UPDATE commande SET total = COALESCE((SELECT SUM(quantite * prix_unitaire) FROM ligne_commande WHERE commande_id = ?), 0) WHERE id = ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            try (PreparedStatement ps = conn.prepareStatement(sqlUpsert)) {
                ps.setInt(1, commandeId);
                ps.setInt(2, ligne.getPlatId());
                ps.setInt(3, ligne.getQuantite());
                ps.setDouble(4, ligne.getPrixUnitaire());
                ps.executeUpdate();
            }

            try (PreparedStatement psTotal = conn.prepareStatement(sqlRecalculTotal)) {
                psTotal.setInt(1, commandeId);
                psTotal.setInt(2, commandeId);
                psTotal.executeUpdate();
            }

            conn.commit();
        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    @Override
    public void supprimerLigne(int commandeId, int ligneId) throws Exception {
        String sqlDelete = "DELETE FROM ligne_commande WHERE id = ? AND commande_id = ?";
        String sqlRecalculTotal =
            "UPDATE commande SET total = COALESCE((SELECT SUM(quantite * prix_unitaire) FROM ligne_commande WHERE commande_id = ?), 0) WHERE id = ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            try (PreparedStatement ps = conn.prepareStatement(sqlDelete)) {
                ps.setInt(1, ligneId);
                ps.setInt(2, commandeId);
                ps.executeUpdate();
            }

            try (PreparedStatement psTotal = conn.prepareStatement(sqlRecalculTotal)) {
                psTotal.setInt(1, commandeId);
                psTotal.setInt(2, commandeId);
                psTotal.executeUpdate();
            }

            conn.commit();
        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    @Override
    public void changerStatutEtLibererTable(int commandeId, String nouveauStatut, int tableId) throws Exception {
        String sqlCmd = "UPDATE commande SET statut = ? WHERE id = ?";
        String sqlTable = "UPDATE table_resto SET statut = 'LIBRE' WHERE id = ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            try (PreparedStatement psCmd = conn.prepareStatement(sqlCmd)) {
                psCmd.setString(1, nouveauStatut);
                psCmd.setInt(2, commandeId);
                psCmd.executeUpdate();
            }

            try (PreparedStatement psTable = conn.prepareStatement(sqlTable)) {
                psTable.setInt(1, tableId);
                psTable.executeUpdate();
            }

            conn.commit();
        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    @Override
    public int countByStatut(String statut) throws Exception {
        String sql = "SELECT COUNT(*) FROM commande WHERE statut = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }

    @Override
    public double calculerChiffreAffaires() throws Exception {
        String sql = "SELECT COALESCE(SUM(total), 0) FROM commande WHERE statut = 'PAYEE'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        }
        return 0.0;
    }

    @Override
    public List<Commande> findRecent(int limite) throws Exception {
        List<Commande> liste = new ArrayList<>();
        String sql =
            "SELECT c.id, c.date_commande, c.statut, c.total, c.table_id, t.numero AS numero_table, " +
            "c.utilisateur_id, u.nom_complet AS nom_serveur " +
            "FROM commande c " +
            "JOIN table_resto t ON c.table_id = t.id " +
            "JOIN utilisateur u ON c.utilisateur_id = u.id " +
            "ORDER BY c.date_commande DESC LIMIT ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limite);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    liste.add(mapCommande(rs));
                }
            }
        }
        return liste;
    }

    private Commande mapCommande(ResultSet rs) throws SQLException {
        Commande cmd = new Commande();
        cmd.setId(rs.getInt("id"));
        Timestamp ts = rs.getTimestamp("date_commande");
        if (ts != null) {
            cmd.setDateCommande(ts.toLocalDateTime());
        }
        cmd.setStatut(rs.getString("statut"));
        cmd.setTotal(rs.getDouble("total"));
        cmd.setTableId(rs.getInt("table_id"));
        cmd.setNumeroTable(rs.getInt("numero_table"));
        cmd.setUtilisateurId(rs.getInt("utilisateur_id"));
        cmd.setNomServeur(rs.getString("nom_serveur"));
        return cmd;
    }
}
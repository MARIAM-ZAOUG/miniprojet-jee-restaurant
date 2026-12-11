package com.restaurant.web;

import com.restaurant.model.TableResto;
import com.restaurant.service.MetierException;
import com.restaurant.service.TableRestoService;
import com.restaurant.util.ApplicationFactory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/tables")
public class TableRestoServlet extends HttpServlet {

    private TableRestoService tableRestoService;

    @Override
    public void init() {
        this.tableRestoService = ApplicationFactory.getTableRestoService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null || action.isBlank()) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    TableResto nouvelleTable = new TableResto();
                    nouvelleTable.setStatut("LIBRE");
                    request.setAttribute("table", nouvelleTable);
                    request.getRequestDispatcher("/WEB-INF/views/tables/formTable.jsp").forward(request, response);
                    break;

                case "edit":
                    int editId = Integer.parseInt(request.getParameter("id"));
                    TableResto table = tableRestoService.trouverParId(editId);
                    request.setAttribute("table", table);
                    request.getRequestDispatcher("/WEB-INF/views/tables/formTable.jsp").forward(request, response);
                    break;

                case "delete":
                    int deleteId = Integer.parseInt(request.getParameter("id"));
                    tableRestoService.supprimer(deleteId);
                    request.getSession().setAttribute("successMessage", "Table supprimée avec succès.");
                    response.sendRedirect(request.getContextPath() + "/tables");
                    break;

                default:
                    String numeroParam = request.getParameter("numero");
                    String statutParam = request.getParameter("statut");
                    Integer numero = null;
                    if (numeroParam != null && !numeroParam.isBlank()) {
                        try {
                            numero = Integer.parseInt(numeroParam.trim());
                        } catch (NumberFormatException ignored) {}
                    }

                    List<TableResto> tables = tableRestoService.rechercher(numero, statutParam);
                    request.setAttribute("tables", tables);
                    request.setAttribute("filtreNumero", numeroParam);
                    request.setAttribute("filtreStatut", statutParam);
                    request.getRequestDispatcher("/WEB-INF/views/tables/listeTables.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", e.getMessage());
            response.sendRedirect(request.getContextPath() + "/tables");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        TableResto table = new TableResto();
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isBlank()) {
            table.setId(Integer.parseInt(idParam));
        }

        try {
            table.setNumero(Integer.parseInt(request.getParameter("numero")));
            table.setCapacite(Integer.parseInt(request.getParameter("capacite")));
            table.setStatut(request.getParameter("statut"));

            tableRestoService.enregistrer(table);
            request.getSession().setAttribute("successMessage", "Table enregistrée avec succès.");
            response.sendRedirect(request.getContextPath() + "/tables");
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Le numéro et la capacité doivent être des nombres valides.");
            request.setAttribute("table", table);
            request.getRequestDispatcher("/WEB-INF/views/tables/formTable.jsp").forward(request, response);
        } catch (MetierException e) {
            request.setAttribute("errorMessage", e.getMessage());
            request.setAttribute("table", table);
            request.getRequestDispatcher("/WEB-INF/views/tables/formTable.jsp").forward(request, response);
        }
    }
}
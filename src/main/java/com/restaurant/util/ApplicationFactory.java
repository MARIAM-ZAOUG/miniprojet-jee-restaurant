package com.restaurant.util;

import com.restaurant.dao.*;
import com.restaurant.dao.impl.*;
import com.restaurant.service.*;
import com.restaurant.service.impl.*;

public class ApplicationFactory {

    private static final UtilisateurDAO utilisateurDAO = new UtilisateurDAOImpl();
    private static final TableRestoDAO tableRestoDAO = new TableRestoDAOImpl();
    private static final PlatDAO platDAO = new PlatDAOImpl();
    private static final CommandeDAO commandeDAO = new CommandeDAOImpl();

    private static final AuthService authService = new AuthServiceImpl(utilisateurDAO);
    private static final TableRestoService tableRestoService = new TableRestoServiceImpl(tableRestoDAO);
    private static final PlatService platService = new PlatServiceImpl(platDAO);
    private static final CommandeService commandeService = new CommandeServiceImpl(commandeDAO, tableRestoDAO, platDAO);

    private ApplicationFactory() {
    }

    public static AuthService getAuthService() {
        return authService;
    }

    public static TableRestoService getTableRestoService() {
        return tableRestoService;
    }

    public static PlatService getPlatService() {
        return platService;
    }

    public static CommandeService getCommandeService() {
        return commandeService;
    }
}
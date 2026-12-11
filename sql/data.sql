USE gestion_restaurant;

INSERT INTO utilisateur (nom_complet, login, mot_de_passe, role) VALUES
('Administrateur Principal', 'admin', '1234', 'ADMIN'),
('Youssef Serveur', 'serveur1', '1234', 'SERVEUR');

INSERT INTO table_resto (numero, capacite, statut) VALUES
(1, 2, 'LIBRE'),
(2, 4, 'LIBRE'),
(3, 4, 'LIBRE'),
(4, 6, 'LIBRE'),
(5, 8, 'LIBRE');

INSERT INTO plat (nom, categorie, prix, disponible) VALUES
('Salade Marocaine', 'ENTREE', 25.00, TRUE),
('Harira Traditionnelle', 'ENTREE', 20.00, TRUE),
('Tajine Poulet Citron', 'PLAT', 65.00, TRUE),
('Couscous Royal', 'PLAT', 80.00, TRUE),
('Pastilla au Poulet', 'PLAT', 75.00, TRUE),
('Salade de Fruits', 'DESSERT', 25.00, TRUE),
('Thé à la Menthe', 'BOISSON', 15.00, TRUE),
('Jus d''Orange Frais', 'BOISSON', 20.00, TRUE);
-- Ce script est exécuté à chaque démarrage pour garantir un état de base propre.

-- Vider les tables dans le bon ordre pour respecter les contraintes de clé étrangère
-- (On vide les tables "enfants" avant les tables "parents")
SET FOREIGN_KEY_CHECKS = 0; -- Désactive temporairement la vérification des clés
TRUNCATE TABLE supplier_categories;
TRUNCATE TABLE movement;
TRUNCATE TABLE product;
TRUNCATE TABLE _user;
TRUNCATE TABLE supplier;
TRUNCATE TABLE client;
TRUNCATE TABLE category;
SET FOREIGN_KEY_CHECKS = 1; -- Réactive la vérification

-- Insertion des Catégories
INSERT INTO category (id, name, description) VALUES
(1, 'Électronique', 'Appareils électroniques et gadgets'),
(2, 'Consommables', 'Fournitures de bureau, papier, etc.'),
(3, 'Périphériques', 'Claviers, souris, écrans'),
(4, 'Réseaux', 'Routeurs, câbles, switchs');

-- Insertion de l'Utilisateur Admin (mot de passe: admin123)
INSERT INTO _user (id, name, email, password, role)
VALUES (1, 'Admin Esprim', 'admin@esprim.com', '$2a$10$Nn/RnjL0Y5rR6ZbkDSUb5O6MoLNwF0QTRBjlAIWnINOw.pXNvI9j2', 'ADMIN');

-- Vous pouvez ajouter ici d'autres données de test si vous le souhaitez
-- Par exemple, quelques produits ou fournisseurs pour commencer
INSERT INTO product (id, name, reference, current_stock, alert_threshold, category_id) VALUES
(1, 'Imprimante Canon', 'CAN-PIX-5S', 5, 2, 1),
(2, 'Ramette de papier A4', 'PAP-A4-80G', 50, 10, 2);

CREATE DATABASE sav_w12_tp02_wassim_halitim
USE sav_w12_tp02_wassim_halitim;

CREATE TABLE techniciens (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  email VARCHAR(255) NOT NULL,
  nom VARCHAR(120) NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT uq_techniciens_email UNIQUE (email)
);

CREATE TABLE ticket (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  titre VARCHAR(160) NOT NULL,
  description TEXT NULL,
  ouvert_le DATE NOT NULL,
  est_urgent BOOLEAN NOT NULL DEFAULT FALSE,
  technicien_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_ticket_technicien
    FOREIGN KEY (technicien_id) REFERENCES techniciens (id)
);

INSERT INTO techniciens (email, nom) VALUES
  ('lea.martin@example.com', 'Martin'),
  ('samir.ali@example.com', 'Ali');



INSERT INTO ticket (titre, description, ouvert_le, est_urgent, technicien_id) VALUES
  ('VPN instable', 'Coupures aléatoires', '2026-04-10', TRUE, 1),
  ('Demande de licence IDE', NULL, '2026-04-11', FALSE, 2);
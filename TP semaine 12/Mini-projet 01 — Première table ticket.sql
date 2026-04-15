CREATE DATABASE  sav_w12_tp01_Wassim_Halitim;
USE sav_w12_tp01_Wassim_Halitim;

CREATE TABLE ticket (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  titre VARCHAR(160) NOT NULL,
  description TEXT NULL,
  ouvert_le DATE NOT NULL,
  est_urgent BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (id)
);

INSERT INTO ticket (titre, description, ouvert_le, est_urgent) VALUES
  ('Imprimante ne démarre pas', 'LED orange clignotante', '2026-04-10', TRUE),
  ('Lenteur réseau open space', NULL, '2026-04-11', FALSE),
  ('Réinstallation poste dev', 'Demande pour Windows 11', '2026-04-12', FALSE);

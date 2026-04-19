-- Luodaan tietokanta jos sitä ei ole
CREATE DATABASE IF NOT EXISTS appdb;

-- Luodaan käyttäjä jos sitä ei ole
CREATE USER IF NOT EXISTS 'appuser'@'%' IDENTIFIED BY 'changeme';

-- Annetaan käyttäjälle kaikki oikeudet tietokantaan
GRANT ALL PRIVILEGES ON appdb.* TO 'appuser'@'%';

-- Päivitetään oikeudet
FLUSH PRIVILEGES;
DROP DATABASE IF EXISTS przychodnia;

CREATE DATABASE przychodnia;

USE przychodnia;

-- Tabela lekarze
CREATE TABLE lekarze (
    id_lekarza INT AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(45),
    nazwisko VARCHAR(45)
);



-- Tabela leki
CREATE TABLE leki (
    id_leki INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_leku VARCHAR(45)
);

-- Tabela klienci
CREATE TABLE klienci (
    id_klient INT AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(45),
    nazwisko VARCHAR(45),
    id_lekarza INT,
    FOREIGN KEY (id_lekarza) REFERENCES lekarze(id_lekarza)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Tabela wizyty
CREATE TABLE wizyty (
    id_wizyty INT AUTO_INCREMENT PRIMARY KEY,
    data_rejestracji DATE,
    data_wizyty DATE,
    id_klienta INT,
    id_lekarza INT,
    id_leku INT,
    FOREIGN KEY (id_klienta) REFERENCES klienci(id_klient)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_leku) REFERENCES leki(id_leki)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    FOREIGN KEY (id_lekarza) REFERENCES lekarze(id_lekarza)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Dane lekarze
INSERT INTO lekarze (imie, nazwisko) VALUES 
    ('Adrian', 'LaCebula'),
    ('Maciek', 'Aqua');

-- Dane klienci
INSERT INTO klienci (imie, nazwisko, id_lekarza) VALUES 
    ('Kamil', 'Joniec', 1),
    ('Igor', 'Wickowski', 1);

-- Dane leki
INSERT INTO leki (nazwa_leku) VALUES
    ('Ibuprofen'),
    ('Paracetamol');

-- Dane wizyty – podając id_klienta i id_leku
INSERT INTO wizyty (data_rejestracji, data_wizyty, id_klienta, id_leku, id_lekarza ) VALUES
    ('2025-09-01', '2025-10-01', 1, 1,2),
    ('2025-09-03', '2025-09-21', 2, 2,1);

































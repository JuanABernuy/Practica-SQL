-- Ejercicio 1: --

CREATE TABLE ParaiZooHuesped (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  animal TEXT NOT NULL,
  nombre TEXT NOT NULL,
  sexo TEXT NOT NULL CHECK (sexo IN ('Macho', 'Hembra')),
  fecha_nacimiento DATE CHECK (fecha_nacimiento IS date(fecha_nacimiento)),
  especie TEXT NOT NULL CHECK (especie IN ('Carnívoro', 'Herbívoro')),
  fecha_incorporacion DATE NOT NULL CHECK (fecha_incorporacion IS date(fecha_incorporacion)),
  kg_comida_diaria REAL NOT NULL CHECK (kg_comida_diaria > 0),
  jaula INTEGER NOT NULL,
  peso_llegada_kg REAL NOT NULL CHECK (peso_llegada_kg > 0),
  CHECK (fecha_incorporacion >= fecha_nacimiento)
);

-- fecha_nacimiento no es NOT NULL porque hay animales de los que no se puede determinar la edad.

-- Ejercicio 2: --

INSERT INTO ParaiZooHuesped (animal, nombre, sexo, fecha_nacimiento, especie, fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada_kg)
VALUES ('Conejo', 'Parches', 'Macho', '2017-09-20', 'Herbívoro', '2019-09-13', 0.25, 24, 1.5);

-- Parches cumplía 2 años 7 días después del 13.09.2019, por lo tanto nació el 20.09.2017.

-- Ejercicio 3: --

INSERT INTO ParaiZooHuesped (animal, nombre, sexo, fecha_nacimiento, especie, fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada_kg)
VALUES ('Caballo', 'Spirit', 'Macho', '2009-08-07', 'Herbívoro', '2019-10-02', 3, 15, 230),
  ('Pava', 'Perla', 'Hembra', '2018-09-21', 'Herbívoro', '2019-10-02', 0.5, 23, 42);

-- Ejercicio 4: --

INSERT INTO ParaiZooHuesped (animal, nombre, sexo, fecha_nacimiento, especie, fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada_kg)
VALUES ('Tigresa', 'Fresa', 'Hembra', NULL, 'Carnívoro', '2019-11-20', 4, 31, 42);

-- Ejercicio 5: --

INSERT INTO ParaiZooHuesped (animal, nombre, sexo, fecha_nacimiento, especie, fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada_kg)
VALUES ('Cocodrilo', 'Nilo', 'Macho', NULL, 'Carnívoro', '2019-12-12', 5, 47, 44);

DROP TABLE IF EXISTS game;

CREATE TABLE game (
    game_id INT PRIMARY KEY,
    game_title VARCHAR(255) UNIQUE NOT NULL,
    quantity INT,
    price DECIMAL(5, 2)
);

\COPY game from './game.csv' WITH CSV HEADER;

DROP TABLE IF EXISTS action_figure;

CREATE TABLE action_figure (
    id SERIAL PRIMARY KEY,
    action_figure_title VARCHAR(255) NOT NULL UNIQUE,
    quantity INT,
    price DECIMAL(5, 2)
);

\COPY action_figure from './action_figure.csv' WITH CSV HEADER;

DROP SEQUENCE IF EXISTS action_figure_id_seq CASCADE;
CREATE SEQUENCE action_figure_id_seq;
ALTER TABLE action_figure
ALTER COLUMN id SET DEFAULT nextval('action_figure_id_seq');
SELECT setval('action_figure_id_seq', (SELECT MAX(id) FROM action_figure));

DROP TABLE IF EXISTS poster;

CREATE TABLE poster (
    id SERIAL PRIMARY KEY,
    poster_title VARCHAR(255) NOT NULL UNIQUE,
    quantity INT,
    price DECIMAL(5, 2)
);

DROP SEQUENCE IF EXISTS poster_id_seq CASCADE;
CREATE SEQUENCE poster_id_seq;
ALTER TABLE poster
ALTER COLUMN id SET DEFAULT nextval('poster_id_seq');
SELECT setval('poster_id_seq', (SELECT MAX(id) FROM poster));

\COPY poster from './poster.csv' WITH CSV HEADER;

DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    position VARCHAR(255) NOT NULL,
    price DECIMAL(8, 2)
);

\COPY employee from './employee.csv' WITH CSV HEADER;
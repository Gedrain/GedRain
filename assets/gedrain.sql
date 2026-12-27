-- Create a fresh catalogue in this directory with the following command.
-- sqlite3 gedrain.db < gedrain.sql
PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE characters (
    id   INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE portraits (
    plate      INTEGER PRIMARY KEY CHECK (plate > 0),
    study      TEXT NOT NULL UNIQUE,
    asset_path TEXT NOT NULL UNIQUE
);

CREATE TABLE portrait_cast (
    plate        INTEGER NOT NULL REFERENCES portraits (plate),
    position     INTEGER NOT NULL CHECK (position > 0),
    character_id INTEGER NOT NULL REFERENCES characters (id),
    PRIMARY KEY (plate, position),
    UNIQUE (plate, character_id)
);

CREATE TABLE projects (
    id          INTEGER PRIMARY KEY,
    name        TEXT NOT NULL UNIQUE,
    description TEXT NOT NULL,
    url         TEXT NOT NULL UNIQUE
);

CREATE TABLE contacts (
    channel TEXT NOT NULL COLLATE NOCASE PRIMARY KEY,
    address TEXT NOT NULL
);

INSERT INTO characters (id, name) VALUES
    (1, 'Lilith'),
    (2, 'The Empress');

INSERT INTO portraits (plate, study, asset_path) VALUES
    (1, 'CRIMSON', 'assets/portrait-crimson.webp'),
    (2, 'SILVER', 'assets/portrait-silver.webp'),
    (3, 'ALTER EGOS', 'assets/portrait-alter-egos.webp');

INSERT INTO portrait_cast (plate, position, character_id) VALUES
    (1, 1, 1),
    (2, 1, 2),
    (3, 1, 1),
    (3, 2, 2);

INSERT INTO projects (id, name, description, url) VALUES
    (1, 'Iznanka for Final Fantasy XIV',
        'Dalamud plugin with combat rotation settings, chat translation, and character export to Blender via Meddle.',
        'https://github.com/Gedrain/Iznanka-Releases'),
    (2, 'CICADAMATA Russian localization',
        'Russian translation made with the NOTFOUNDVPN team, with a glossary and installers for Windows, Linux, and Steam Deck.',
        'https://github.com/Gedrain/CICADAMATA-RU'),
    (3, 'NekoCore',
        'An installable communication web app prototype that builds on PIXELchat and Nekochat.',
        'https://github.com/Gedrain/NekoCore'),
    (4, 'December Square',
        'A 3D New Year’s scene on Red Square with 27 interactive portraits, a group photograph and a handwritten letter.',
        'https://iznanka.tech/'),
    (5, 'Club Noir',
        'Website design for a Final Fantasy XIV nightclub (18+), including the home page lettering and the DJ and photographer profiles.',
        'https://noirclub.info/');

INSERT INTO contacts (channel, address) VALUES
    ('Email', 'white-rabbit@iznanka.tech'),
    ('Telegram', 'https://t.me/Gedrain'),
    ('Discord', 'gedrain');

CREATE VIEW gallery AS
SELECT portraits.plate,
       portraits.study,
       characters.name AS subject,
       portrait_cast.position,
       portraits.asset_path
FROM portraits
JOIN portrait_cast ON portrait_cast.plate = portraits.plate
JOIN characters ON characters.id = portrait_cast.character_id;

COMMIT;

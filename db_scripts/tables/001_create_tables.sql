CREATE DATABASE IF NOT EXISTS pokemon_tcg;
USE pokemon_tcg;

CREATE TABLE tbl_collections (
    id INT AUTO_INCREMENT PRIMARY KEY,
    collectionSetName VARCHAR(80) NOT NULL,
    releaseDate DATE,
    totalCardsInCollection SMALLINT UNSIGNED
);

CREATE TABLE tbl_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    typeName VARCHAR(20) NOT NULL
);

CREATE TABLE tbl_stages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    stageName VARCHAR(15) NOT NULL
);

CREATE TABLE tbl_cards (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hp SMALLINT UNSIGNED,
    name VARCHAR(60) NOT NULL,
    type_id INT,
    stage_id INT,
    info VARCHAR(255),
    attack VARCHAR(80),
    damage VARCHAR(10),
    weak VARCHAR(20),
    resistance VARCHAR(20),
    retreat VARCHAR(10),
    cardNumberInCollection SMALLINT UNSIGNED,
    collection_id INT,
    FOREIGN KEY (collection_id) REFERENCES tbl_collections(id) ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (type_id) REFERENCES tbl_types(id) ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (stage_id) REFERENCES tbl_stages(id) ON DELETE SET NULL ON UPDATE CASCADE
);

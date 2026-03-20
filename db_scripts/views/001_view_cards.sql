CREATE VIEW vw_cards_with_fk_names AS
SELECT 
    c.id,
    c.hp,
    c.name,
    t.typeName AS typeName,
    s.stageName AS stageName,
    c.info,
    c.attack,
    c.damage,
    c.weak,
    c.resistance,
    c.retreat,
    c.cardNumberInCollection,
    col.collectionSetName AS collectionSetName,
    col.releaseDate AS collectionReleaseDate,
    col.totalCardsInCollection AS totalCardsInCollection
FROM tbl_cards c
LEFT JOIN tbl_types t ON c.type_id = t.id
LEFT JOIN tbl_stages s ON c.stage_id = s.id
LEFT JOIN tbl_collections col ON c.collection_id = col.id;

SELECT * FROM vw_cards_with_fk_names;

-- SELECT statement specify each column individually
SELECT 
    id,
    hp,
    name,
    typeName,
    stageName,
    info,
    attack,
    damage,
    weak,
    resistance,
    retreat,
    cardNumberInCollection,
    collectionSetName,
    collectionReleaseDate,
    totalCardsInCollection
FROM vw_cards_with_fk_names;

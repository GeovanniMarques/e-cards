INSERT INTO tbl_collections (collectionSetName, releaseDate, totalCardsInCollection)
VALUES
('Base Set', '1999-01-09', 102),
('Jungle', '1999-06-16', 64),
('Fossil', '1999-10-10', 62);

INSERT INTO tbl_types (typeName)
VALUES
('Grass'),
('Fire'),
('Water'),
('Lightning'),
('Psychic'),
('Fighting'),
('Colorless'),
('Darkness'),
('Metal'),
('Fairy'),
('Dragon');


INSERT INTO tbl_stages (stageName)
VALUES
('Basic'),
('Stage 1'),
('Stage 2'),
('EX'),
('GX'),
('V'),
('VSTAR'),
('VMAX');

INSERT INTO tbl_cards (
    hp, name, type_id, stage_id, info, attack, damage,
    weak, resistance, retreat, cardNumberInCollection, collection_id
)
VALUES
-- 1. Bulbasaur
(40, 'Bulbasaur', 1, 1, 'A strange seed was planted on its back at birth.',
 'Leech Seed', '20', 'Fire', NULL, '1', 44, 1),

-- 2. Ivysaur
(60, 'Ivysaur', 1, 2, 'When the bulb on its back grows large, it appears to lose the ability to stand.',
 'Vine Whip', '30', 'Fire', NULL, '2', 30, 1),

-- 3. Venusaur
(100, 'Venusaur', 1, 3, 'The plant blooms when it is absorbing solar energy.',
 'Solar Beam', '60', 'Fire', NULL, '2', 15, 1),

-- 4. Charmander
(50, 'Charmander', 2, 1, 'Obviously prefers hot places.',
 'Ember', '30', 'Water', NULL, '1', 46, 1),

-- 5. Charmeleon
(80, 'Charmeleon', 2, 2, 'When it swings its burning tail, it raises the temperature.',
 'Flamethrower', '50', 'Water', NULL, '2', 24, 1),

-- 6. Charizard
(120, 'Charizard', 2, 3, 'Spits fire that is hot enough to melt boulders.',
 'Fire Spin', '100', 'Water', 'Fighting', '3', 4, 1),

-- 7. Squirtle
(40, 'Squirtle', 3, 1, 'Shoots water at prey while in the water.',
 'Bubble', '10', 'Lightning', NULL, '1', 63, 1),

-- 8. Wartortle
(70, 'Wartortle', 3, 2, 'Often hides in water to stalk unwary prey.',
 'Water Gun', '40', 'Lightning', NULL, '1', 42, 1),

-- 9. Blastoise
(100, 'Blastoise', 3, 3, 'A brutal Pokémon with pressurized water jets.',
 'Hydro Pump', '40+', 'Lightning', NULL, '3', 2, 1),

-- 10. Pikachu
(40, 'Pikachu', 4, 1, 'When several of these Pokémon gather, their electricity could build and cause lightning storms.',
 'Thunder Jolt', '30', 'Fighting', 'Metal', '1', 58, 1);

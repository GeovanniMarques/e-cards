INSERT INTO tbl_cards (
    hp, name, type_id, stage_id, info, attack, damage,
    weak, resistance, retreat, cardNumberInCollection, collection_id
)
VALUES
(40, 'Bulbasaur', 1, 1, 'A strange seed was planted on its back at birth.', 'Leech Seed', '20', 'Fire', NULL, '1', 44, 1),
(60, 'Ivysaur', 1, 2, 'The bulb on its back grows by drawing energy.', 'Vine Whip', '30', 'Fire', NULL, '2', 30, 1),
(100, 'Venusaur', 1, 3, 'The plant blooms when absorbing solar energy.', 'Solar Beam', '60', 'Fire', NULL, '2', 15, 1),

(50, 'Charmander', 2, 1, 'Obviously prefers hot places.', 'Ember', '30', 'Water', NULL, '1', 46, 1),
(80, 'Charmeleon', 2, 2, 'When it swings its burning tail, it raises the temperature.', 'Flamethrower', '50', 'Water', NULL, '2', 24, 1),
(120, 'Charizard', 2, 3, 'Spits fire hot enough to melt boulders.', 'Fire Spin', '100', 'Water', 'Fighting', '3', 4, 1),

(40, 'Squirtle', 3, 1, 'Shoots water at prey while in the water.', 'Bubble', '10', 'Lightning', NULL, '1', 63, 1),
(70, 'Wartortle', 3, 2, 'Often hides in water to stalk prey.', 'Water Gun', '40', 'Lightning', NULL, '1', 42, 1),
(100, 'Blastoise', 3, 3, 'A brutal Pokémon with pressurized water jets.', 'Hydro Pump', '40+', 'Lightning', NULL, '3', 2, 1),

(40, 'Pikachu', 4, 1, 'Its electric sacs can produce lightning storms.', 'Thunder Jolt', '30', 'Fighting', 'Metal', '1', 58, 1),
(60, 'Raichu', 4, 2, 'Its long tail serves as a ground to protect itself.', 'Thunder', '60', 'Fighting', 'Metal', '1', 14, 1),

(50, 'Gastly', 5, 1, 'Almost invisible, this gaseous Pokémon cloaks the target.', 'Lick', '10', 'Psychic', 'Fighting', '0', 33, 1),
(60, 'Haunter', 5, 2, 'Because of its ability to slip through walls, it is said to be from another dimension.', 'Nightmare', '10', 'Psychic', 'Fighting', '0', 29, 1),
(80, 'Gengar', 5, 3, 'Under a full moon, this Pokémon likes to mimic shadows.', 'Dark Mind', '30', 'Psychic', 'Fighting', '1', 5, 1),

(40, 'Machop', 6, 1, 'Loves to build its muscles.', 'Low Kick', '20', 'Psychic', NULL, '1', 52, 1),
(80, 'Machoke', 6, 2, 'Its muscular body is so powerful it must wear a belt.', 'Karate Chop', '50', 'Psychic', NULL, '2', 34, 1),
(100, 'Machamp', 6, 3, 'Using its four arms, it can deliver powerful punches.', 'Seismic Toss', '60', 'Psychic', NULL, '3', 8, 1),

(50, 'Pidgey', 7, 1, 'A common sight in forests and woods.', 'Gust', '10', 'Lightning', 'Fighting', '1', 57, 1),
(60, 'Pidgeotto', 7, 2, 'Very protective of its sprawling territory.', 'Whirlwind', '20', 'Lightning', 'Fighting', '1', 22, 1),
(80, 'Pidgeot', 7, 3, 'When hunting, it skims the surface of water.', 'Hurricane', '30', 'Lightning', 'Fighting', '2', 8, 1);

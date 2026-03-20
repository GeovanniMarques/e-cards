INSERT INTO tbl_cards (
    hp, name, type_id, stage_id, info, attack, damage,
    weak, resistance, retreat, cardNumberInCollection, collection_id
)
VALUES
(40, 'Spearow', 7, 1, 'Eats bugs in grassy areas.', 'Peck', '10', 'Lightning', 'Fighting', '1', 70, 1),
(60, 'Fearow', 7, 2, 'With its huge wings, it can keep aloft without ever landing.', 'Drill Peck', '30', 'Lightning', 'Fighting', '1', 22, 1),

(50, 'Doduo', 7, 1, 'A bird that makes up for its poor flying with fast foot speed.', 'Fury Attack', '10x', 'Lightning', 'Fighting', '1', 48, 1),
(70, 'Dodrio', 7, 2, 'Uses its three brains to execute complex plans.', 'Rage', '10+', 'Lightning', 'Fighting', '1', 34, 1),

(40, 'Jigglypuff', 7, 1, 'Uses its cute round eyes to lull foes to sleep.', 'Sing', '0', 'Fighting', NULL, '1', 54, 1),
(70, 'Wigglytuff', 7, 2, 'Its body is full of elasticity.', 'Lullaby', '0', 'Fighting', NULL, '2', 32, 1),

(50, 'Eevee', 7, 1, 'Its genetic code is unstable.', 'Quick Attack', '10+', 'Fighting', NULL, '1', 55, 1),
(70, 'Porygon', 7, 1, 'A Pokémon created by computer science.', 'Conversion', '0', 'Fighting', NULL, '1', 39, 1),

(40, 'Sandshrew', 6, 1, 'Burrows deep underground.', 'Scratch', '10', 'Water', NULL, '1', 61, 1),
(70, 'Sandslash', 6, 2, 'Curls into a spiny ball to protect itself.', 'Slash', '40', 'Water', NULL, '1', 28, 1),

(50, 'Mankey', 6, 1, 'Extremely quick to anger.', 'Scratch', '20', 'Psychic', NULL, '1', 56, 1),
(80, 'Primeape', 6, 2, 'Always furious and tenacious to boot.', 'Fury Swipes', '20x', 'Psychic', NULL, '1', 42, 1),

(40, 'Onix', 6, 1, 'Burrows at high speed through the ground.', 'Rock Throw', '10', 'Grass', NULL, '3', 56, 1),
(60, 'Hitmonlee', 6, 1, 'Extremely flexible and elastic.', 'Stretch Kick', '20', 'Psychic', NULL, '1', 7, 1),
(60, 'Hitmonchan', 6, 1, 'Skilled in punching.', 'Special Punch', '40', 'Psychic', NULL, '2', 7, 1),

(40, 'Psyduck', 3, 1, 'Always tormented by headaches.', 'Scratch', '10', 'Lightning', NULL, '1', 54, 1),
(70, 'Golduck', 3, 2, 'Often seen swimming elegantly.', 'Psyshock', '20', 'Lightning', NULL, '1', 34, 1),

(40, 'Seel', 3, 1, 'Loves freezing cold conditions.', 'Headbutt', '10', 'Lightning', NULL, '1', 58, 1),
(80, 'Dewgong', 3, 2, 'Stores thermal energy in its body.', 'Aurora Beam', '50', 'Lightning', NULL, '2', 25, 1),

(50, 'Staryu', 3, 1, 'An enigmatic Pokémon that can regenerate limbs.', 'Slap', '20', 'Lightning', NULL, '1', 65, 1),
(60, 'Starmie', 3, 2, 'Its central core glows with mysterious energy.', 'Recover', '0', 'Lightning', NULL, '1', 64, 1),

(40, 'Voltorb', 4, 1, 'Usually found in power plants.', 'Tackle', '10', 'Fighting', 'Metal', '1', 67, 1),
(60, 'Electrode', 4, 2, 'Stores electrical energy inside its body.', 'Selfdestruct', '80', 'Fighting', 'Metal', '1', 21, 1),

(40, 'Koffing', 5, 1, 'Its body is full of poisonous gas.', 'Foul Gas', '10', 'Psychic', 'Fighting', '1', 51, 1),
(60, 'Weezing', 5, 2, 'A dangerous Pokémon that stores toxic gases.', 'Smog', '20', 'Psychic', 'Fighting', '2', 29, 1),

(50, 'Cubone', 6, 1, 'Wears the skull of its deceased mother.', 'Bone Club', '10', 'Grass', NULL, '1', 50, 1),
(90, 'Marowak', 6, 2, 'Small and weak, but tough and tenacious.', 'Bonemerang', '30x', 'Grass', NULL, '1', 39, 1),

(40, 'Lickitung', 7, 1, 'Its tongue is twice the length of its body.', 'Lick', '10', 'Fighting', NULL, '2', 38, 1),
(70, 'Chansey', 7, 1, 'A rare and elusive Pokémon.', 'Double-Edge', '80', 'Fighting', NULL, '1', 3, 1),
(90, 'Snorlax', 7, 1, 'Very lazy. Just eats and sleeps.', 'Body Slam', '30', 'Fighting', NULL, '4', 11, 1);

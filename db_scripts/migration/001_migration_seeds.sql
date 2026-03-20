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
(100, 'Blastoise', 3, 3, 'A brutal PokÃ©mon with pressurized water jets.',
 'Hydro Pump', '40+', 'Lightning', NULL, '3', 2, 1),

-- 10. Pikachu
(40, 'Pikachu', 4, 1, 'When several of these PokÃ©mon gather, their electricity could build and cause lightning storms.',
 'Thunder Jolt', '30', 'Fighting', 'Metal', '1', 58, 1);
GO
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
(100, 'Blastoise', 3, 3, 'A brutal PokÃ©mon with pressurized water jets.', 'Hydro Pump', '40+', 'Lightning', NULL, '3', 2, 1),

(40, 'Pikachu', 4, 1, 'Its electric sacs can produce lightning storms.', 'Thunder Jolt', '30', 'Fighting', 'Metal', '1', 58, 1),
(60, 'Raichu', 4, 2, 'Its long tail serves as a ground to protect itself.', 'Thunder', '60', 'Fighting', 'Metal', '1', 14, 1),

(50, 'Gastly', 5, 1, 'Almost invisible, this gaseous PokÃ©mon cloaks the target.', 'Lick', '10', 'Psychic', 'Fighting', '0', 33, 1),
(60, 'Haunter', 5, 2, 'Because of its ability to slip through walls, it is said to be from another dimension.', 'Nightmare', '10', 'Psychic', 'Fighting', '0', 29, 1),
(80, 'Gengar', 5, 3, 'Under a full moon, this PokÃ©mon likes to mimic shadows.', 'Dark Mind', '30', 'Psychic', 'Fighting', '1', 5, 1),

(40, 'Machop', 6, 1, 'Loves to build its muscles.', 'Low Kick', '20', 'Psychic', NULL, '1', 52, 1),
(80, 'Machoke', 6, 2, 'Its muscular body is so powerful it must wear a belt.', 'Karate Chop', '50', 'Psychic', NULL, '2', 34, 1),
(100, 'Machamp', 6, 3, 'Using its four arms, it can deliver powerful punches.', 'Seismic Toss', '60', 'Psychic', NULL, '3', 8, 1),

(50, 'Pidgey', 7, 1, 'A common sight in forests and woods.', 'Gust', '10', 'Lightning', 'Fighting', '1', 57, 1),
(60, 'Pidgeotto', 7, 2, 'Very protective of its sprawling territory.', 'Whirlwind', '20', 'Lightning', 'Fighting', '1', 22, 1),
(80, 'Pidgeot', 7, 3, 'When hunting, it skims the surface of water.', 'Hurricane', '30', 'Lightning', 'Fighting', '2', 8, 1);
GO
INSERT INTO tbl_cards (
    hp, name, type_id, stage_id, info, attack, damage,
    weak, resistance, retreat, cardNumberInCollection, collection_id
)
VALUES
(50, 'Caterpie', 1, 1, 'Its short feet are tipped with suction pads.', 'String Shot', '10', 'Fire', NULL, '1', 45, 1),
(70, 'Metapod', 1, 2, 'Hardens its shell to protect itself.', 'Harden', '0', 'Fire', NULL, '2', 54, 1),
(80, 'Beedrill', 1, 3, 'Flies at high speed and attacks using its large venomous stingers.', 'Twineedle', '30x', 'Fire', 'Fighting', '1', 17, 1),

(40, 'Weedle', 1, 1, 'Often found in forests, eating leaves.', 'Poison Sting', '10', 'Fire', NULL, '1', 69, 1),
(60, 'Kakuna', 1, 2, 'Almost incapable of moving, it can only harden its shell.', 'Stiffen', '0', 'Fire', NULL, '2', 33, 1),
(80, 'Butterfree', 1, 3, 'In battle, it flaps its wings to release toxic dust.', 'Whirlwind', '20', 'Fire', 'Fighting', '1', 21, 1),

(40, 'Vulpix', 2, 1, 'At the time of birth, it has one tail.', 'Confuse Ray', '10', 'Water', NULL, '1', 68, 1),
(70, 'Ninetales', 2, 2, 'Very smart and very vengeful.', 'Fire Blast', '80', 'Water', NULL, '1', 12, 1),

(50, 'Growlithe', 2, 1, 'Very friendly and faithful to people.', 'Flare', '20', 'Water', NULL, '1', 28, 1),
(80, 'Arcanine', 2, 2, 'A legendary PokÃ©mon in China.', 'Flamethrower', '50', 'Water', NULL, '2', 23, 1),

(40, 'Poliwag', 3, 1, 'Its newly grown legs prevent it from running.', 'Water Gun', '10', 'Lightning', NULL, '1', 59, 1),
(60, 'Poliwhirl', 3, 2, 'Capable of living in or out of water.', 'Amnesia', '20', 'Lightning', NULL, '1', 36, 1),
(90, 'Poliwrath', 3, 3, 'Swims powerfully using all the muscles in its body.', 'Whirlpool', '40', 'Lightning', NULL, '3', 13, 1),

(40, 'Magikarp', 3, 1, 'In the distant past, it was stronger.', 'Tackle', '10', 'Lightning', NULL, '1', 35, 1),
(100, 'Gyarados', 3, 2, 'Rarely seen in the wild. Huge and vicious.', 'Dragon Rage', '50', 'Lightning', 'Fighting', '3', 6, 1),

(40, 'Magnemite', 4, 1, 'Uses anti-gravity to stay suspended.', 'Thunder Wave', '10', 'Fighting', 'Metal', '1', 52, 1),
(60, 'Magneton', 4, 2, 'Formed by several Magnemite linked together.', 'Selfdestruct', '80', 'Fighting', 'Metal', '1', 9, 1),

(30, 'Abra', 5, 1, 'Sleeps 18 hours a day.', 'Psyshock', '10', 'Psychic', 'Fighting', '1', 43, 1),
(50, 'Kadabra', 5, 2, 'It emits special alpha waves.', 'Recover', '0', 'Psychic', 'Fighting', '1', 32, 1),
(80, 'Alakazam', 5, 3, 'Its brain can outperform a supercomputer.', 'Confuse Ray', '30', 'Psychic', 'Fighting', '2', 1, 1),

(50, 'Drowzee', 5, 1, 'Puts enemies to sleep then eats their dreams.', 'Pound', '10', 'Psychic', 'Fighting', '1', 49, 1),
(60, 'Hypno', 5, 2, 'Carries a pendulum-like device.', 'Hypnosis', '0', 'Psychic', 'Fighting', '2', 8, 1),

(70, 'Geodude', 6, 1, 'Found in fields and mountains.', 'Tackle', '10', 'Grass', NULL, '1', 36, 1),
(80, 'Graveler', 6, 2, 'Rolls down slopes to move.', 'Rock Throw', '40', 'Grass', NULL, '2', 37, 1),
(100, 'Golem', 6, 3, 'Its body can withstand volcanic eruptions.', 'Explosion', '80', 'Grass', NULL, '4', 36, 1),

(40, 'Rattata', 7, 1, 'Bites anything when it attacks.', 'Bite', '20', 'Fighting', NULL, '1', 67, 1),
(60, 'Raticate', 7, 2, 'Gnaws on anything with its fangs.', 'Super Fang', '0', 'Fighting', NULL, '1', 40, 1),

(50, 'Meowth', 7, 1, 'Appears to be fascinated by shiny coins.', 'Pay Day', '10', 'Fighting', NULL, '1', 56, 1),
(70, 'Persian', 7, 2, 'Has a vicious temperament.', 'Scratch', '20', 'Fighting', NULL, '1', 42, 1),

(60, 'Farfetch''d', 7, 1, 'Lives where reedy plants grow.', 'Leek Slap', '30', 'Lightning', 'Fighting', '1', 27, 1),
(70, 'Kangaskhan', 7, 1, 'Raises its young in its belly pouch.', 'Comet Punch', '20x', 'Fighting', NULL, '3', 5, 1);
GO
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
(70, 'Porygon', 7, 1, 'A PokÃ©mon created by computer science.', 'Conversion', '0', 'Fighting', NULL, '1', 39, 1),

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

(50, 'Staryu', 3, 1, 'An enigmatic PokÃ©mon that can regenerate limbs.', 'Slap', '20', 'Lightning', NULL, '1', 65, 1),
(60, 'Starmie', 3, 2, 'Its central core glows with mysterious energy.', 'Recover', '0', 'Lightning', NULL, '1', 64, 1),

(40, 'Voltorb', 4, 1, 'Usually found in power plants.', 'Tackle', '10', 'Fighting', 'Metal', '1', 67, 1),
(60, 'Electrode', 4, 2, 'Stores electrical energy inside its body.', 'Selfdestruct', '80', 'Fighting', 'Metal', '1', 21, 1),

(40, 'Koffing', 5, 1, 'Its body is full of poisonous gas.', 'Foul Gas', '10', 'Psychic', 'Fighting', '1', 51, 1),
(60, 'Weezing', 5, 2, 'A dangerous PokÃ©mon that stores toxic gases.', 'Smog', '20', 'Psychic', 'Fighting', '2', 29, 1),

(50, 'Cubone', 6, 1, 'Wears the skull of its deceased mother.', 'Bone Club', '10', 'Grass', NULL, '1', 50, 1),
(90, 'Marowak', 6, 2, 'Small and weak, but tough and tenacious.', 'Bonemerang', '30x', 'Grass', NULL, '1', 39, 1),

(40, 'Lickitung', 7, 1, 'Its tongue is twice the length of its body.', 'Lick', '10', 'Fighting', NULL, '2', 38, 1),
(70, 'Chansey', 7, 1, 'A rare and elusive PokÃ©mon.', 'Double-Edge', '80', 'Fighting', NULL, '1', 3, 1),
(90, 'Snorlax', 7, 1, 'Very lazy. Just eats and sleeps.', 'Body Slam', '30', 'Fighting', NULL, '4', 11, 1);
GO

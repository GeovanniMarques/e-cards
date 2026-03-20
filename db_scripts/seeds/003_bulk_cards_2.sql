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
(80, 'Arcanine', 2, 2, 'A legendary Pokémon in China.', 'Flamethrower', '50', 'Water', NULL, '2', 23, 1),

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

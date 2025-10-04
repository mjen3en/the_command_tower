-- ========================
-- USERS
-- ========================
INSERT INTO users (id, username, password_hash) VALUES
  (1, 'alice', 'hash_password1'),
  (2, 'bob', 'hash_password2'),
  (3, 'charlie', 'hash_password3'),
  (4, 'diana', 'hash_password4'),
  (5, 'eric', 'hash_password5'),
  (6, 'fiona', 'hash_password6'),
  (7, 'george', 'hash_password7'),
  (8, 'hannah', 'hash_password8'),
  (9, 'ivan', 'hash_password9');

-- ========================
-- CARDS
-- ========================
-- Commanders
INSERT INTO cards (id, card_name, mana_cost, cmc, colors, color_identity, type_line, oracle_text, power, toughness, loyalty, rarity, set_name, set_code, is_commander) VALUES
('6d3f5f07-719e-44a6-af3e-fa56f90d3f28', 'Jhoira, Weatherlight Captain', '{2}{U}{R}', 4, 'U,R', 'U,R', 'Legendary Creature — Human Artificer', 'Whenever you cast a historic spell, draw a card.', '2', '3', NULL, 'mythic', 'Dominaria', 'DOM', 1),
('ae1dbce1-9635-4dd2-97dc-4c406df2d6d3', 'Atraxa, Praetors'' Voice', '{G}{W}{U}{B}', 4, 'G,W,U,B', 'G,W,U,B', 'Legendary Creature — Angel Horror', 'Flying, vigilance, deathtouch, lifelink. At the beginning of your end step, proliferate.', '4', '4', NULL, 'mythic', 'Commander 2016', 'C16', 1),
('b2d6e7e0-3a4f-4f5b-b827-6c48d6a0843b', 'Muldrotha, the Gravetide', '{3}{B}{G}{U}', 6, 'B,G,U', 'B,G,U', 'Legendary Creature — Elemental', 'You may play up to one land and cast one permanent spell of each permanent type from your graveyard each turn.', '6', '6', NULL, 'mythic', 'Dominaria', 'DOM', 1),
('d80b0cc0-1a8b-42b2-bc5f-bcf79b7fa4b7', 'Edgar Markov', '{3}{R}{W}{B}', 6, 'R,W,B', 'R,W,B', 'Legendary Creature — Vampire', 'Whenever you cast another vampire, create a 1/1 black Vampire token with lifelink.', '4', '4', NULL, 'mythic', 'Conspiracy', 'CNS', 1),
('2f5362fb-6f07-4bb8-8f13-1d7a0d7ffb43', 'Korvold, Fae-Cursed King', '{2}{B}{R}{G}', 5, 'B,R,G', 'B,R,G', 'Legendary Creature — Dragon', 'Whenever you sacrifice a permanent, put a +1/+1 counter on Korvold. When Korvold attacks, draw a card for each permanent you sacrificed this turn.', '4', '4', NULL, 'mythic', 'Throne of Eldraine', 'ELD', 1),
('3e44e24d-c1c7-46d3-8fd6-868fb1151096', 'Chulane, Teller of Tales', '{2}{G}{W}{U}', 5, 'G,W,U', 'G,W,U', 'Legendary Creature — Merfolk Wizard', 'Whenever you cast a creature spell, draw a card and you may put a land from your hand onto the battlefield.', '3', '4', NULL, 'mythic', 'Throne of Eldraine', 'ELD', 1),
('6f2a2c20-45f0-449d-9e1f-51a5a01715b4', 'Nicol Bolas, the Ravager', '{1}{U}{B}{R}', 4, 'U,B,R', 'U,B,R', 'Legendary Creature — Elder Dragon', 'When Nicol Bolas, the Ravager enters the battlefield, each opponent discards a card. Transform into Nicol Bolas, the Conqueror on your next upkeep.', '4', '4', NULL, 'mythic', 'War of the Spark', 'WAR', 1),
('52b6c4c9-4a8c-4524-9ee5-05f2e57c2e7e', 'Krenko, Mob Boss', '{2}{R}{R}', 4, 'R', 'R', 'Legendary Creature — Goblin', 'At the beginning of your upkeep, create X 1/1 red Goblin creature tokens, where X is the number of Goblins you control.', '3', '3', NULL, 'mythic', 'Commander 2018', 'C18', 1),
('f13de8ab-9c55-4fc0-a5b6-77d063c2f71c', 'Omnath, Locus of Creation', '{R}{G}{W}{U}', 4, 'R,G,W,U', 'R,G,W,U', 'Legendary Creature — Elemental', 'Landfall — Whenever a land enters the battlefield under your control, draw a card and gain 1 life.', '4', '4', NULL, 'mythic', 'Zendikar Rising', 'ZNR', 1);

-- Staples / Support
INSERT INTO cards (id, card_name, mana_cost, cmc, colors, color_identity, type_line, oracle_text, power, toughness, loyalty, rarity, set_name, set_code, is_commander) VALUES
('a0f41bc9-d557-4c0d-8245-bd266b7f1ad1', 'Sol Ring', '{1}', 1, '', '', 'Artifact', '{T}: Add {C}{C}.', NULL, NULL, NULL, 'uncommon', 'Commander 2011', 'CMD', 0),
('58b1fa6b-1f5e-4fbd-93dc-2c2c021a0b16', 'Solemn Simulacrum', '{4}', 4, '', '', 'Artifact Creature — Golem', 'When Solemn Simulacrum dies, you may search your library for a basic land card, put it onto the battlefield tapped, then shuffle your library.', '2', '2', NULL, 'uncommon', 'Magic 2011', 'M11', 0),
('d98c9ed0-a4dd-4a7e-8b42-e3870b71ba6f', 'Cryptic Command', '{1}{U}{U}{U}', 4, 'U', 'U', 'Instant', 'Choose two — Counter target spell; or return target permanent to its owner''s hand; or tap all creatures your opponents control; or draw a card.', NULL, NULL, NULL, 'mythic', 'Lorwyn', 'LRW', 0),
('a84adf1b-ff8d-45d8-8e97-4175911c8b6d', 'Lightning Bolt', '{R}', 1, 'R', 'R', 'Instant', 'Lightning Bolt deals 3 damage to any target.', NULL, NULL, NULL, 'common', 'Magic 2010', 'M10', 0),
('5ec2b3a7-8f8a-4e41-9a0e-8b6d39c76f91', 'Rhystic Study', '{2}{U}', 3, 'U', 'U', 'Enchantment', 'Whenever an opponent casts a spell, you may draw a card unless that player pays {1}.', NULL, NULL, NULL, 'rare', 'Prophecy', 'PCY', 0),
('41a9a75e-df0c-4c2f-8c93-4327d65b49a5', 'Smothering Tithe', '{3}{W}', 4, 'W', 'W', 'Enchantment', 'Whenever an opponent draws a card, that player may pay {2}. If they don''t, create a colorless Treasure artifact token with "{T}, Sacrifice this artifact: Add one mana of any color."', NULL, NULL, NULL, 'rare', 'Ravnica Allegiance', 'RNA', 0),
('bfaef43a-1c7d-42dd-94bb-14ec8b4cb768', 'Cyclonic Rift', '{1}{U}', 2, 'U', 'U', 'Instant', 'Return all nonland permanents you don’t control to their owners’ hands. Overload {5}{U}{U}.', NULL, NULL, NULL, 'mythic', 'Return to Ravnica', 'RTR', 0),
('0c4fa5d2-95db-42b2-8925-7b3e13b5d646', 'Swiftfoot Boots', '{2}', 2, '', '', 'Artifact — Equipment', 'Equipped creature has hexproof and haste. Equip {1}.', NULL, NULL, NULL, 'uncommon', 'Commander 2013', 'C13', 0),
('75cf9915-6712-42c3-89c2-df6a6c7ccfd2', 'Demonic Tutor', '{1}{B}', 2, 'B', 'B', 'Sorcery', 'Search your library for a card and put it into your hand. Then shuffle your library.', NULL, NULL, NULL, 'rare', 'Alpha', 'ALA', 0),
('91a65991-6029-4b7d-8e4f-b90f92f05454', 'Cultivate', '{2}{G}', 3, 'G', 'G', 'Sorcery', 'Search your library for up to two basic land cards, reveal them, put one onto the battlefield tapped and the other into your hand. Then shuffle your library.', NULL, NULL, NULL, 'common', 'Core Set 2019', 'M19', 0),
('c6f1f8b0-6e1f-4c9f-bc8d-3f07a1b0d9cd', 'Mana Crypt', '{0}', 0, '', '', 'Artifact', 'At the beginning of your upkeep, flip a coin. If you lose the flip, Mana Crypt deals 3 damage to you. {T}: Add {C}{C}.', NULL, NULL, NULL, 'mythic', 'Unlimited', '2ED', 0);

-- ========================
-- DECKS
-- ========================
INSERT INTO decks (user_id, commander_id) VALUES
  (1, '6d3f5f07-719e-44a6-af3e-fa56f90d3f28'), -- Alice - Jhoira
  (2, 'ae1dbce1-9635-4dd2-97dc-4c406df2d6d3'), -- Bob - Atraxa
  (3, 'b2d6e7e0-3a4f-4f5b-b827-6c48d6a0843b'), -- Charlie - Muldrotha
  (4, 'd80b0cc0-1a8b-42b2-bc5f-bcf79b7fa4b7'), -- Diana - Edgar
  (5, '2f5362fb-6f07-4bb8-8f13-1d7a0d7ffb43'), -- Eric - Korvold
  (6, '3e44e24d-c1c7-46d3-8fd6-868fb1151096'), -- Fiona - Chulane
  (7, '6f2a2c20-45f0-449d-9e1f-51a5a01715b4'), -- George - Nicol Bolas
  (8, '52b6c4c9-4a8c-4524-9ee5-05f2e57c2e7e'), -- Hannah - Krenko
  (9, 'f13de8ab-9c55-4fc0-a5b6-77d063c2f71c'); -- Ivan - Omnath

-- ========================
-- DECK_CARDS (4–5 sample cards per deck)
-- ========================
INSERT INTO deck_cards (deck_id, card_id) VALUES
  -- Alice - Jhoira
  (1, 'd98c9ed0-a4dd-4a7e-8b42-e3870b71ba6f'),
  (1, 'bfaef43a-1c7d-42dd-94bb-14ec8b4cb768'),
  (1, '0c4fa5d2-95db-42b2-8925-7b3e13b5d646'),
  (1, 'a0f41bc9-d557-4c0d-8245-bd266b7f1ad1'),

  -- Bob - Atraxa
  (2, '5ec2b3a7-8f8a-4e41-9a0e-8b6d39c76f91'),
  (2, '41a9a75e-df0c-4c2f-8c93-4327d65b49a5'),
  (2, '91a65991-6029-4b7d-8e4f-b90f92f05454'),
  (2, '75cf9915-6712-42c3-89c2-df6a6c7ccfd2'),

  -- Charlie - Muldrotha
  (3, 'a0f41bc9-d557-4c0d-8245-bd266b7f1ad1'),
  (3, '0c4fa5d2-95db-42b2-8925-7b3e13b5d646'),
  (3, 'bfaef43a-1c7d-42dd-94bb-14ec8b4cb768'),

  -- Diana - Edgar
  (4, 'a84adf1b-ff8d-45d8-8e97-4175911c8b6d'),
  (4, '58b1fa6b-1f5e-4fbd-93dc-2c2c021a0b16'),
  (4, '75cf9915-6712-42c3-89c2-df6a6c7ccfd2'),
  (4, '0c4fa5d2-95db-42b2-8925-7b3e13b5d646'),

  -- Eric - Korvold
  (5, '91a65991-6029-4b7d-8e4f-b90f92f05454'),
  (5, 'a0f41bc9-d557-4c0d-8245-bd266b7f1ad1'),
  (5, '41a9a75e-df0c-4c2f-8c93-4327d65b49a5'),
  (5, 'd98c9ed0-a4dd-4a7e-8b42-e3870b71ba6f'),

  -- Fiona - Chulane
  (6, '91a65991-6029-4b7d-8e4f-b90f92f05454'),
  (6, '5ec2b3a7-8f8a-4e41-9a0e-8b6d39c76f91'),
  (6, '0c4fa5d2-95db-42b2-8925-7b3e13b5d646'),
  (6, 'bfaef43a-1c7d-42dd-94bb-14ec8b4cb768'),

  -- George - Nicol Bolas
  (7, 'd98c9ed0-a4dd-4a7e-8b42-e3870b71ba6f'),
  (7, '75cf9915-6712-42c3-89c2-df6a6c7ccfd2'),
  (7, 'a0f41bc9-d557-4c0d-8245-bd266b7f1ad1'),
  (7, 'bfaef43a-1c7d-42dd-94bb-14ec8b4cb768'),

  -- Hannah - Krenko
  (8, 'a84adf1b-ff8d-45d8-8e97-4175911c8b6d'),
  (8, '0c4fa5d2-95db-42b2-8925-7b3e13b5d646'),
  (8, '58b1fa6b-1f5e-4fbd-93dc-2c2c021a0b16'),
  (8, 'a0f41bc9-d557-4c0d-8245-bd266b7f1ad1'),

  -- Ivan - Omnath
  (9, '91a65991-6029-4b7d-8e4f-b90f92f05454'),
  (9, '41a9a75e-df0c-4c2f-8c93-4327d65b49a5'),
  (9, 'bfaef43a-1c7d-42dd-94bb-14ec8b4cb768');

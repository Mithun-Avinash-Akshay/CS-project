CREATE DATABASE recipebook;
USE recipebook;

-- ------------------- INGREDIENTS TABLE -------------------
DROP TABLE IF EXISTS ingredients;
CREATE TABLE ingredients (
    ingredient_id INT PRIMARY KEY AUTO_INCREMENT,
    ingredient_name VARCHAR(50) NOT NULL,
    symbol VARCHAR(5) NOT NULL
);

INSERT INTO ingredients (ingredient_name, symbol) VALUES
('Tomato', '🍅'),
('Onion', '🧅'),
('Rice', '🍚'),
('Egg', '🥚'),
('Salt', '🧂'),
('Milk', '🥛'),
('Cheese', '🧀'),
('Potato', '🥔'),
('Bread', '🍞'),
('Butter', '🧈'),
('Carrot', '🥕'),
('Cabbage', '🥬'),
('Spinach', '🌿'),
('Green Peas', '🟢'),
('Garlic', '🧄'),
('Ginger', '🫚'),
('Coriander', '🌱'),
('Cumin Seeds', '🫘'),
('Chili Powder', '🌶️'),
('Turmeric', '🟠'),
('Mustard Seeds', '⚫'),
('Curd', '🥣'),
('Paneer', '🧊'),
('Chicken', '🍗'),
('Fish', '🐟'),
('Mutton', '🥩'),
('Lemon', '🍋'),
('Sugar', '🍭'),
('Honey', '🍯'),
('Chili', '🌶'),
('Capsicum', '🫑'),
('Cauliflower', '🥦'),
('Corn', '🌽'),
('Beans', '🫘'),
('Beetroot', '🟥'),
('Coconut', '🥥'),
('Coconut Milk', '🥛'),
('Curry Leaves', '🍃'),
('Pepper', '⚫'),
('Cloves', '🌰'),
('Cardamom', '🟤'),
('Cinnamon', '🥖'),
('Bread Crumbs', '🍞'),
('Oil', '🛢️'),
('Ghee', '🧈'),
('Flour', '🌾'),
('Baking Powder', '🧪'),
('Baking Soda', '🧪'),
('Vinegar', '🍶'),
('Soy Sauce', '🥢'),
('Tomato Sauce', '🍅'),
('Pasta', '🍝'),
('Macaroni', '🍲'),
('Noodles', '🍜'),
('Green Chili', '🌶'),
('Red Chili', '🌶️'),
('Cashew', '🥜'),
('Almond', '🌰'),
('Walnut', '🥥'),
('Water', '💧'),
('Dal', '🥣'),
('Sweet Potato', '🍠');

-- ------------------- RECIPES TABLE -------------------
-- ------------------- DROP AND CREATE RECIPES TABLE -------------------
DROP TABLE IF EXISTS recipes;

CREATE TABLE recipes (
    recipe_id INT PRIMARY KEY AUTO_INCREMENT,
    recipe_name VARCHAR(100) NOT NULL,
    ingredients_required VARCHAR(200) NOT NULL,
    instructions TEXT NOT NULL,
    full_recipe TEXT NOT NULL
);

-- ------------------- DROP AND CREATE RECIPES TABLE -------------------
DROP TABLE IF EXISTS recipes;

-- ------------------- CREATE TABLE WITH NUTRITIONAL VALUES -------------------
CREATE TABLE recipes (
    recipe_id INT PRIMARY KEY AUTO_INCREMENT,
    recipe_name VARCHAR(100) NOT NULL,
    ingredients_required VARCHAR(200) NOT NULL,
    instructions TEXT NOT NULL,
    full_recipe TEXT NOT NULL,
    calories INT DEFAULT 0,
    fat INT DEFAULT 0,
    protein INT DEFAULT 0
);

-- ------------------- INSERT 30 UNIQUE RECIPES -------------------
INSERT INTO recipes (recipe_name, ingredients_required, instructions, full_recipe, calories, fat, protein) VALUES
('Tomato Rice', '1,2,3,5,10', 'Cook rice, sauté onion & tomato with butter, mix well with salt.',
'Boil rice until fluffy. Sauté chopped onion and tomato in butter for 5-7 minutes until soft. Mix rice with the sautéed mixture, season with salt, and cook 2 more minutes.', 250, 8, 6),
('Omelette', '4,2,5,10', 'Beat eggs, add onion and salt, cook in butter.',
'Beat eggs thoroughly with chopped onion and salt. Heat butter in a pan and pour the egg mixture. Cook for 2-3 minutes on each side until golden and firm.', 180, 12, 12),
('Cheese Sandwich', '9,10,7,5', 'Apply butter on bread, place cheese, grill till golden.',
'Spread butter on bread slices. Place cheese in between and sprinkle salt. Grill on medium heat for 4-5 minutes until cheese melts and bread is golden.', 300, 15, 10),
('Mashed Potato', '8,10,5', 'Boil potatoes, mash with butter and salt.',
'Boil peeled potatoes until tender. Mash them with butter and a pinch of salt. Serve warm with optional garnishing of herbs.', 200, 7, 4),
('Vegetable Pulao', '3,11,12,14,21,33,5,10', 'Cook rice with vegetables and mild spices.',
'Boil rice separately until half cooked. Sauté carrot, cabbage, spinach, green peas in butter. Mix rice with sautéed veggies, season with salt, and cook for 5 more minutes.', 280, 9, 6),
('Veg Noodles', '54,31,33,34,30,44,50', 'Boil noodles, stir-fry veggies with sauces.',
'Boil noodles until tender and drain. Stir-fry capsicum, green peas, cabbage, carrot in soy sauce. Add noodles and toss for 3-4 minutes. Serve hot.', 320, 10, 8),
('White Sauce Pasta', '52,6,7,10,5', 'Cook pasta, prepare white sauce with milk and cheese, mix.',
'Boil pasta until al dente. Prepare white sauce with milk, butter, and cheese. Combine pasta with sauce and cook for 2 minutes, then season with salt.', 350, 14, 12),
('Red Sauce Pasta', '52,1,51,5', 'Cook pasta, make tomato sauce, mix and season.',
'Boil pasta until soft. Cook chopped tomato and tomato sauce with salt for 5 minutes. Mix pasta with sauce and simmer for 2 minutes.', 300, 8, 10),
('Chicken Curry', '24,1,2,15,16,10,19,20,5', 'Cook chicken with onion-tomato-spice masala.',
'Sauté onion, garlic, ginger, and tomato in butter for 5 minutes. Add chicken and spices, cook for 10 minutes. Simmer until chicken is tender and sauce thickens.', 450, 20, 35),
('Fish Fry', '25,27,19,39,44,5', 'Marinate fish with lemon & spices, shallow fry.',
'Marinate fish with lemon juice, chili, mustard seeds, and salt for 15 minutes. Heat butter and shallow fry fish until golden brown on both sides. Serve hot.', 400, 18, 30),
('Mutton Curry', '26,1,2,15,16,10,5', 'Slow cook mutton with onion & tomato masala.',
'Sauté onion, garlic, ginger, tomato in butter for 5 minutes. Add mutton and salt, cook covered for 30-40 minutes. Serve hot when tender.', 500, 25, 38),
('Lemon Rice', '3,27,21,10,5', 'Mix cooked rice with lemon juice and tempered spices.',
'Boil rice and keep warm. Mix lemon juice and butter into rice, temper with coriander and optional spices. Cook 2 more minutes and serve.', 220, 7, 5),
('Curd Rice', '3,22,5', 'Mix curd with rice, add salt and tempering.',
'Boil rice and cool slightly. Mix curd and salt into rice. Optionally, add tempering of mustard seeds and curry leaves before serving.', 210, 6, 6),
('Palak Paneer', '13,23,1,2,15,16,7,5', 'Cook spinach with spices, blend, add paneer cubes.',
'Sauté onion, garlic, ginger, and tomato in butter. Cook spinach and blend into a smooth paste. Add paneer cubes, cheese, and simmer 5 minutes.', 300, 18, 15),
('Capsicum Fry', '31,2,10,19,5', 'Fry capsicum with onion and chili powder.',
'Slice capsicum and onion. Fry in butter for 3-4 minutes. Add chili powder and salt, cook for 2 more minutes.', 180, 8, 3),
('Salad Bowl', '11,12,14,27,5', 'Mix all veggies with lemon juice and salt.',
'Chop carrot, cabbage, and spinach. Add lemon juice and salt. Mix well and serve fresh.', 150, 2, 4),
('Sambar', '1,2,11,33,28,38,19,5', 'Prepare tamarind dal base, add veggies, temper.',
'Cook dal with tamarind paste until soft. Add chopped veggies and spices, cook 10 minutes. Temper with mustard seeds and serve hot.', 200, 5, 10),
('Rasam', '1,2,38,39,5', 'Make tamarind-spiced broth, boil, add seasoning.',
'Boil tamarind water with tomato, onion, garlic, and ginger for 10 minutes. Add salt. Serve hot with garnishing of coriander.', 120, 1, 3),
('Chapati with Curry', '46,1,2,15,5', 'Prepare chapati dough, make simple onion-tomato curry.',
'Knead flour into soft dough. Cook chapati on tawa. Prepare onion-tomato curry and serve alongside chapati.', 250, 6, 6),
('Paratha', '46,10,5', 'Stuffed or plain paratha cooked on tawa with ghee.',
'Knead dough with flour, butter, and salt. Roll into paratha and cook on hot tawa until golden brown. Serve hot.', 280, 10, 5),
('Gulab Jamun', '28,5,10,6,46', 'Make dough balls, fry, soak in sugar syrup.',
'Mix curd, milk, flour, butter, and salt into a smooth dough. Shape into balls and fry until golden. Soak in sugar syrup for 10 minutes before serving.', 350, 12, 5),
('Cookies', '35,47,28,10,6', 'Mix dough, bake till crisp golden.',
'Prepare dough with cashew, milk, curd, salt, and butter. Shape cookies and place on baking tray. Bake at 180°C for 12-15 minutes.', 300, 15, 6),
('Cupcakes', '46,47,48,28,10,6', 'Make cake batter, bake in small cups.',
'Mix flour, milk, baking powder, curd, salt, and butter to make batter. Pour into cupcake molds. Bake at 180°C for 15-20 minutes.', 320, 14, 6),
('Paneer Butter Masala', '23,1,2,15,16,10,7,5', 'Cook paneer in rich tomato-onion butter gravy.',
'Sauté onion, garlic, ginger, tomato in butter for 5 minutes. Add paneer and cheese, simmer 5 minutes. Season with salt and serve hot.', 400, 20, 18),
('Aloo Gobi', '8,32,2,15,16,19,5', 'Cook potato and cauliflower with spices.',
'Sauté onion, garlic, ginger for 3 minutes. Add potato and cauliflower, cook 10 minutes. Add chili powder and salt, cook 5 more minutes.', 300, 12, 7),
('Mixed Veg Curry', '8,11,12,14,31,33,2,1,5', 'Cook assorted vegetables with onion-tomato gravy.',
'Sauté onion and tomato 5 minutes. Add all vegetables and cook 10 minutes. Add salt and simmer 5 more minutes.', 280, 10, 6),
('Lassi', '22,28', 'Blend curd with sugar to make a sweet lassi.',
'Take curd and sugar, blend until smooth. Pour into glass. Serve chilled.', 120, 2, 4),
('Masala Milk', '6,28,40,41,42', 'Boil milk with spices and sugar.',
'Boil milk for 5 minutes. Add sugar and spices, stir. Serve hot.', 180, 5, 6);


CREATE TABLE IF NOT EXISTS favorites (
    fav_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT unique not null ,
    recipe_name VARCHAR(255) not null
);

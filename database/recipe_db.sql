-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- 主机： 127.0.0.1:3308
-- 生成日期： 2026-09-06 15:52:09
-- 服务器版本： 8.4.7
-- PHP 版本： 8.3.28

DROP DATABASE IF EXISTS recipe_db;
CREATE DATABASE recipe_db CHARACTER SET utf8 COLLATE utf8_general_ci;
USE recipe_db;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `recipe_db`
--

-- --------------------------------------------------------

--
-- 表的结构 `comments`
--

DROP TABLE IF EXISTS `comments`;
CREATE TABLE IF NOT EXISTS `comments` (
  `comment_id` int NOT NULL AUTO_INCREMENT,
  `recipe_id` int NOT NULL,
  `user_id` int NOT NULL,
  `comment_text` text NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`comment_id`),
  KEY `recipe_id` (`recipe_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `comments`
--

INSERT INTO `comments` (`comment_id`, `recipe_id`, `user_id`, `comment_text`, `created_at`) VALUES
(1, 2, 7, 'good', '2026-09-06 01:39:30');

-- --------------------------------------------------------

--
-- 表的结构 `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `message_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`message_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `contact_messages`
--

INSERT INTO `contact_messages` (`message_id`, `name`, `email`, `message`, `created_at`) VALUES
(1, '2500959', '2500959@1utar.my', 'test', '2026-09-06 15:17:25');

-- --------------------------------------------------------

--
-- 表的结构 `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
CREATE TABLE IF NOT EXISTS `ingredients` (
  `ingredient_id` int NOT NULL AUTO_INCREMENT,
  `ingredient_name` varchar(100) NOT NULL,
  PRIMARY KEY (`ingredient_id`),
  UNIQUE KEY `ingredient_name` (`ingredient_name`)
) ENGINE=MyISAM AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `ingredients`
--

INSERT INTO `ingredients` (`ingredient_id`, `ingredient_name`) VALUES
(2, 'Top sirloin'),
(3, 'Baking soda'),
(4, 'Light soy sauce'),
(5, 'Peanut Oil'),
(6, 'Pad Thai-thickness flat rice noodles'),
(7, 'Garlic cloves'),
(8, 'Onion'),
(9, 'Baby bok choy, choi sum stems, Chinese broccoli'),
(10, 'Dark soy sauce'),
(11, 'Oyster sauce'),
(12, 'White sugar'),
(13, 'Water'),
(14, 'Pinch white pepper'),
(15, 'Dry gin'),
(16, 'Dry vermouth'),
(17, 'Brine from green olive jar'),
(18, 'Green olives'),
(19, 'Ice'),
(20, 'Chicken thigh'),
(21, 'Paprika'),
(22, 'Garlic powder'),
(23, 'Dried oregano'),
(24, 'Coriander'),
(25, 'Cayenne pepper'),
(26, 'Brown sugar'),
(27, 'Cooking salt'),
(28, 'Extra virgin olive oil'),
(29, 'Lemon juice'),
(30, 'Medium waxy potatoes'),
(31, 'Large red onion'),
(32, 'Large red capsicum'),
(33, 'Black pepper'),
(34, 'Unsalted butter'),
(35, 'Caster sugar'),
(36, 'Vanilla extract'),
(37, 'Honey'),
(38, 'Large egg'),
(39, 'Smooth peanut butter spread'),
(40, 'Plain flour'),
(41, 'Dark choc chips'),
(42, 'Dried porcini mushrooms'),
(43, 'Red wine'),
(44, 'White button mushrooms'),
(45, 'Olive oil'),
(46, 'Brown or yellow onion'),
(47, 'Finely minced anchovy fillets'),
(48, 'Tomato paste'),
(49, 'Dried thyme'),
(50, 'Fresh bay leaves'),
(51, 'Plain flour (all-purpose)'),
(52, 'Chicken stock'),
(53, 'Parmesan cheese'),
(54, 'Malfadine pasta (curly fettuccini , pictured)'),
(55, 'Broccoli heads'),
(56, 'Streaky bacon'),
(57, 'Extra small basil leaves'),
(58, 'Packed cup basil leaves'),
(59, 'Finely grated garlic'),
(60, 'Dijon mustard'),
(61, 'Ground white pepper'),
(62, 'Apple cider vinegar'),
(63, 'Ice cube'),
(64, 'Sweet tartlet shells'),
(65, 'Fresh raspberries'),
(66, 'Large eggs'),
(67, 'Almond meal'),
(68, 'Apricot jam'),
(69, 'Pistachios'),
(70, 'Lemon zest'),
(71, 'Pinch of salt'),
(72, 'Milk'),
(73, 'Whipped cream'),
(74, 'Decorate – icing sugar, small lemon slices, raspberries, mint sprigs'),
(75, 'Pork mince'),
(76, 'Panko breadcrumbs'),
(77, 'Green onion stems'),
(78, 'Garlic clove'),
(79, 'Ground sage'),
(80, 'Onion powder'),
(81, 'Small onions'),
(82, 'Flour'),
(83, 'Beef stock'),
(84, 'Worcestershire sauce'),
(85, 'Mashed potato'),
(86, 'Finely chopped parsley'),
(87, 'Oil'),
(88, 'Bacon'),
(89, 'Diced vegetables'),
(90, 'Cooked day old white rice'),
(91, 'Eggs'),
(92, 'Green onions'),
(93, 'Chinese cooking wine'),
(94, 'Sesame oil'),
(95, 'White pepper'),
(96, 'Tequila'),
(97, 'Orange juice'),
(98, 'Grenadine syrup'),
(99, 'Orange slices'),
(100, 'Maraschino cherry'),
(101, ';ime juice'),
(102, 'Sugar syrup'),
(103, 'Mint leaves'),
(104, 'White rum'),
(105, 'Soda water'),
(106, 'Lime wedges or slices'),
(107, 'Mint sprigs'),
(108, 'Soy sauce'),
(109, 'Curry powder'),
(110, 'Sugar'),
(111, 'Dried rice vermicelli noodles'),
(112, 'Medium raw shrimp'),
(113, 'Medium onion'),
(114, 'Ginger'),
(115, 'Chinese barbecue pork (Char Siu), thinly sliced'),
(116, 'Red capsicum'),
(117, 'Thinly sliced hot green pepper'),
(118, 'Instant noodle cakes'),
(119, 'Kecap manis'),
(120, 'Ketchup'),
(121, 'Sambal oelak, chilli paste or Sriracha'),
(122, 'Vegetable oil'),
(123, 'Chicken breast or thigh'),
(124, 'Prawns'),
(125, 'Cabbage'),
(126, 'Beansprouts'),
(127, 'Baking powder'),
(128, 'Full-fat milk'),
(129, 'Evaporated milk'),
(130, 'Sweetened condensed milk'),
(131, 'Thickened cream'),
(132, 'Almond extract'),
(133, 'Chuck beef'),
(134, 'Salt'),
(135, 'Pepper'),
(136, 'Mushrooms'),
(137, 'Celery'),
(138, 'Carrot'),
(139, 'Guinness'),
(140, 'Coarsely crushed black pepper'),
(141, 'Quantity shortcrust pastry'),
(142, 'Puff pastry'),
(143, 'Egg'),
(144, 'Ketchup or Aussie Tomato Sauce'),
(145, 'Boneless lamb leg meat'),
(146, 'Corn flour'),
(147, 'Cumin powder'),
(148, 'Ground Sichuan pepper'),
(149, 'Dried Chinese chillis'),
(150, 'Finely minced ginger'),
(151, 'Cloves garlic'),
(152, 'Toasted sesame seeds'),
(153, 'Plain rice'),
(154, 'Butter'),
(155, 'Salt and pepper'),
(156, 'Long grain rice'),
(157, 'Chicken or vegetable broth'),
(158, 'Shallots'),
(159, 'Classic pizza dough'),
(160, 'garlic'),
(161, 'mozzarella cheese'),
(162, 'parmesan'),
(163, 'Drumsticks'),
(164, 'Buttermilk'),
(165, 'Celery salt'),
(166, 'Sweet paprika'),
(167, 'Mustard powder'),
(168, 'Ginger powder'),
(169, 'Whipping cream'),
(170, 'Strawberries'),
(171, 'Pitted dates'),
(172, 'Boiling water'),
(173, 'Vodka'),
(174, 'Kahlua'),
(175, 'Espresso coffee'),
(176, 'Coffee beans'),
(177, 'Yellow curry powder'),
(178, 'Cumin'),
(179, 'Chilli powder'),
(180, 'Uncooked basmati rice'),
(181, 'Small carrot'),
(182, 'Frozen peas'),
(183, 'Cashews'),
(184, 'Yogurt'),
(185, 'Dried ramen or noodle cakes'),
(186, 'Small potatoes'),
(187, 'Carrots'),
(188, 'Large parsnip'),
(189, 'Red onion'),
(190, 'Thyme sprigs'),
(191, 'Sage sprigs'),
(192, 'Parsley'),
(193, 'Thinnish white fish fillet'),
(194, 'Cooking sake'),
(195, 'Small pinch salt'),
(196, 'Small pinch white pepper'),
(197, 'Green onion'),
(198, 'Large red chilli'),
(199, 'Dried shiitake mushrooms'),
(200, 'Pork mince (ground pork)'),
(201, 'White part of green onions'),
(202, 'Wonton wrappers'),
(203, 'Flying fish roe'),
(204, 'Chocolate chips'),
(205, 'Desiccated coconut'),
(206, 'Crushed nuts'),
(207, 'Sprinkles'),
(208, 'all purpose flour'),
(209, 'cocoa powder'),
(210, 'baking powde');

-- --------------------------------------------------------

--
-- 表的结构 `likes`
--

DROP TABLE IF EXISTS `likes`;
CREATE TABLE IF NOT EXISTS `likes` (
  `user_id` int NOT NULL,
  `recipe_id` int NOT NULL,
  `liked_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`recipe_id`),
  KEY `recipe_id` (`recipe_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `likes`
--

INSERT INTO `likes` (`user_id`, `recipe_id`, `liked_at`) VALUES
(7, 2, '2026-09-06 01:40:25'),
(7, 33, '2026-09-06 02:24:00'),
(7, 7, '2026-09-06 01:40:29'),
(7, 9, '2026-09-06 01:40:31'),
(7, 5, '2026-09-06 09:13:12'),
(7, 4, '2026-09-06 09:13:14'),
(7, 11, '2026-09-06 09:29:59');

-- --------------------------------------------------------

--
-- 表的结构 `recipes`
--

DROP TABLE IF EXISTS `recipes`;
CREATE TABLE IF NOT EXISTS `recipes` (
  `recipe_id` int NOT NULL AUTO_INCREMENT,
  `recipe_name` varchar(100) NOT NULL,
  `category` enum('Rice','Noodles','Meat','Vegetable','Dessert','Beverage') DEFAULT NULL,
  `cooking_method` enum('Fry','Deep Fry','Steam','Boil','Bake','Blend') DEFAULT NULL,
  `step` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  PRIMARY KEY (`recipe_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `recipes`
--

INSERT INTO `recipes` (`recipe_id`, `recipe_name`, `category`, `cooking_method`, `step`, `created_at`, `updated_at`, `user_id`) VALUES
(2, 'Beef Rice Noodles', 'Noodles', 'Fry', 'ABBREVIATED RECIPE\r\n1. Tenderise beef – toss with baking soda, leave 20 min, rinse, season with soy sauce. Stir fry – Sauté onion first, then beef, then garlic, then stems. Add leafy greens, prepared noodles, and sauce. Toss well then serve.\r\n\r\nFULL RECIPE\r\nVelvet the beef:\r\n1. Tenderise – Sprinkle the beef with baking soda in a small bowl. Toss with your fingertips to coat, separating the beef slices. Leave for 20 minutes to tenderise.\r\n2. Rinse, dry, season – Rinse in a colander, shake and pat off excess water with a paper towel (no need to be thorough). Place in a bowl and toss with the soy sauce. Set aside. (It doesn\'t need marinating time).\r\n\r\nStir fry:\r\n1. Sauce – Mix ingredients in a small bowl.\r\n2. Soak and rinse noodles – Prepare the noodles according to packet directions (usually soaking in boiling water for 5 – 10 minutes). Drain, then rinse under tap water to remove excess starch so it doesn\'t go gluey when cooked.\r\n3. Cook onion, beef then garlic – Heat the oil over high heat in a large wok or large deep fry pan / skillet (~30cm/12\"). Add the onion for 30 seconds. Add beef and cook until the red is almost gone (~1 minute), then add the garlic and cook for 30 seconds.\r\n4. Stems then everything else – Add the stem part of the Asian greens, toss for 1 minute. Add the leafy part, noodles then sauce (in that order). Toss for 1 1/2 to 2 minutes until the sauce has stained all the noodles and there is no sauce left in the base of the pan. Serve immediately!', '2026-09-03 23:47:48', '2026-09-03 23:47:48', 1),
(3, 'Dirty Martini', 'Beverage', '', 'ABBREVIATED RECIPE:\r\n1. Stir gin, vermouth and brine in an ice filled mixing jug for 30 sec. Strain into chilled glass, garnish with olives.\r\n\r\nFULL RECIPE:\r\n1. Chill martini glass in the fridge or freezer until very cold (~150 – 200ml / 5 – 7oz glass size is ideal size – Note 4)\r\n2. Thread the olives onto a skewer.\r\n3. Stir – Fill a mixing glass about 500ml/2 cups in size (measuring jug or similar) with ice, nearly to the top. Pour in the gin, vermouth and brine. Use a bar spoon or table knife to stir briskly for 30 seconds, stirring around the outside in circles.\r\n4. Garnish – Strain straight away into the glass (don\'t leave, it will dilute). Add the olive skewer. Enjoy!', '2026-09-04 00:01:26', '2026-09-04 00:01:26', 1),
(4, 'One-pan Portuguese Chicken and Potato Bake', 'Meat', 'Bake', 'ABBREVIATED RECIPE:\r\n1. Toss Potato Vegetable Bake ingredients in a roasting pan. Bake 25 minutes at 200°C/390°F (180°C). Coat chicken in seasoning, place on potatoes. Bake 40 min. Serve!\r\n\r\nFULL RECIPE:\r\n1. Preheat oven to 200°C/390°F (180°C fan-forced).\r\n2. Vegetable bake head start– Put all the Potato Vegetable Bake ingredients in a large pan. Toss well to coat, separating the potato slices. Bake for 25 minutes while you prepare the chicken.\r\n3. Portuguese Chicken – Mix the Portuguese Seasoning ingredients in a bowl. Add the chicken and turn to coat.\r\n4. Bake 2 – Place the chicken on top of the potatoes, tucking the excess skin under to form bundles. Bake for 40 minutes or until the chicken is golden and cooked through.\r\n5. Serve the chicken and vegetables with the tasty lemony garlic broth. Bread for mopping is encouraged!', '2026-09-04 00:07:55', '2026-09-04 00:07:55', 1),
(5, 'Choc Chip Peanut Butter Cookies', 'Dessert', '', 'ABBREVIATED RECIPE\r\n1. Melt butter, mix in sugars, then mix in egg, vanilla, salt and honey. Mix in peanut butter until smooth, then the flour and baking soda, and lastly the choc chips. Fridge 1 hr, roll into 16 balls, bake 12 min at 190°C/375°F (170°C fan), cool 10 min on trays. Don\'t forget extra choc chips for surface!\r\n\r\nFULL RECIPE\r\n1. Set aside ~2 1/2 tablespoons of chocolate chips to decorate the surface.\r\n2. Barely melt butter – Put the butter in a microwave proof bowl and microwave in 20 second increments on high until almost melted. Then mix with a wooden spoon to finish melting using residual heat.\r\n3. Make cookie dough – Stir in both the sugars. Then add the egg, vanilla, honey and salt. Stir until combined. Add the peanut butter and stir until smooth (a few little lumps is ok – I don\'t think anyone would complain!)\r\n4. Add dry ingredients – Add the flour then scatter the baking soda across the surface. Mix until the flour is mostly incorporated. Then add most of the choc chips (reserve enough to decorate at the end) and mix until you no longer see flour.\r\n5. Fridge 1 hour – Cover with cling wrap and refrigerate for 1 hour, or up to 2 days. (Note 2)\r\n6. Preheat oven to 190°C/375°F (170°C fan-forced). Line 2 trays with baking paper (parchment paper).\r\n7. Roll the dough into 4cm / 1.6\" balls, you should get 15 – 16 (size 24 cookie scoop, 1 1/2 tbsp). Place on baking paper / parchment paper lined trays, 6 cm / 2.5\" apart. Bake for 12 minutes until golden around the edges and lighter golden on the surface.\r\n8. Top, cool, attack! As soon they come out of the oven, press chocolate chips gently onto the surface (I like to push some in a tiny bit, on a slight angle). Cool on the tray for 10 minutes so they finish cooking and the edges crisp up. Then attack! Or transfer to cooling racks and fully cool before storing in airtight containers.', '2026-09-04 00:12:33', '2026-09-04 00:12:33', 1),
(6, 'Mushroom Ragu Pasta', 'Noodles', '', 'Abbreviated Recipe\r\n1. Soak porcini in wine 30 min, strain and chop, reserve wine. Sauté onion, garlic and anchovy in oil and butter. Cook tomato paste, then cook mushrooms, porcini, salt, thyme and bay leaves 8 min. Add wine, reduce 6 min. Stir in flour, then chicken stock, simmer to thicken. Finish with pepper, parmesan and remaining butter.\r\n\r\nFull Recipe\r\nMUSHROOM RAGU:\r\n1. Soak the dried porcini in red wine for 30 minutes to rehydrate. Strain, then squeeze the excess wine out of the mushrooms. Reserve the wine.\r\n2. Chop the porcini finely (about 3mm/1/8\").\r\n3. Sauté – Heat the olive oil and melt 2 tablespoons of the butter in a large heavy-based pot over medium-high heat (~26cm/10.5\"+). Add the onion, garlic and anchovy. Cook for 2 minutes, stirring regularly with a wooden spoon, until the onion softens.\r\n4. Caramelise tomato paste – Add the tomato paste and cook for 2 minutes, stirring regularly.\r\n5. Cook mushrooms – Add the sliced mushrooms first and cook for 2 minutes, so they reduce in volume a bit. Add the chopped mushrooms, porcini, salt, thyme and bay leaves. Stir and cook for 8 to 10 minutes, stirring from time to time, until the liquid released by the mushrooms is mostly gone.\r\n6. Reduce wine – Pour in the reserved red wine and simmer for 6 minutes, stirring well at first to scrape up the fond at the bottom of the pot, then regularly towards the end. A path drawn with the spoon along the base should briefly hold.\r\n7. Thicken sauce – Add the flour, stir well and cook for 30 seconds. Add the chicken stock, bring to a simmer and cook for 2 minutes, stirring regularly, until it thickens to a rich, gravy-like consistency.\r\n8. Finish with the pepper, parmesan and remaining butter, stirring until everything is combined and the butter has melted through for a beautifully glossy finish. Put the lid on to keep warm while you cook the pasta.\r\nTOSS WITH PASTA:\r\n1. Cook pasta – Bring a large pot of water to the boil over high heat. Add 1 tablespoon of salt and add the pasta. Cook per the packet direction minus 1 minute.\r\n2. Reserve pasta water – Just before draining the pasta, scoop out one cup of pasta cooking water and set aside. Drain the pasta.\r\n3. Toss – Add the cooked pasta and 1/4 cup of the pasta cooking water (the starch in the water helps the sauce stick to the pasta). Toss well on medium heat for 1 minute or until the pasta is all coated with the ragu and serve with a sprinkle of parmesan. Bon appétit!', '2026-09-04 00:19:09', '2026-09-04 00:19:09', 1),
(7, 'Broccoli Wedge Salad', 'Vegetable', 'Bake', 'Abbreviated Recipe\r\n1. Roast broccoli wedges at 160°C / 320°F (140°C fan-forced) for 20-25 min, let cool on tray for 10 min. Cook bacon 5 minutes until crispy, drain. Blitz vinaigrette ingredients until smooth. Layer broccoli, dressing, bacon and parmesan in two rounds on a serving plate. Finish with basil leaves.\r\n\r\nFull Recipe\r\n1. Preheat oven to 160°C / 320°F (140°C fan-forced).\r\n2. Broccoli wedges – Trim off the base of the broccoli, keeping as much of the stem as you can. Use a small knife to cut off the tough outer skin of the stem. Cut the broccoli in half then each half into 4 wedges, being sure to cut through the thick centre stem so each wedge holds together.\r\n3. Roast broccoli – Place the wedges onto a large baking tray. Season each wedge with salt, olive oil and bake for 20 to 25 minutes, until just cooked – it will soften more as it cools on the tray. Let cool on the tray for 10 minutes. (Note 4)\r\n4. Cook bacon – Heat a non-stick pan over medium-high heat. Add the bacon and cook for 5 minutes, stirring regularly until crispy. Strain the fat and set aside.\r\n5. Basil vinaigrette – Place all the vinaigrette ingredients in a tall, narrow container the blender stick fits into all the way to the base. Blitz until combined.\r\n6. Plate – Arrange half the broccoli on a large serving plate, then scatter over half the dressing, bacon and parmesan. Repeat with remaining ingredients. Sprinkle over basil leaves and serve.', '2026-09-04 00:26:51', '2026-09-04 00:26:51', 2),
(8, 'Raspberry Tartlets', 'Dessert', 'Bake', 'ABBREVIATED RECIPE\r\n1. Prepare tartlet shells per this recipe. Make almond cream. Assemble tartlets and bake at 190°C/375°F (170°C fan) for 30 min. Brush apricot. Sprinkle pistachios. Serve.\r\n\r\nFULL RECIPE\r\n1. Make 6 Tartlets Crusts as per this recipe. Fully cool in the tartlet tins before filling.\r\n2. Raspberries – Set aside 18 whole raspberries. Cut the remainder in half.\r\n\r\nMaking Almond Cream:\r\n1. Cream butter – Beat the butter and sugar with a hand-held electric beater on low speed until combined.\r\n2. Finish – Beat in the almond meal just until incorporated. Add eggs one at a time, beating each until fully incorporated before adding the next. The batter will look a little lumpy or even a little curdled, this is normal. (Note 3 & 4)\r\n\r\nAssembling Tartlets:\r\n1. Preheat oven to 190°C/375°F (170°C fan).\r\n2. Assemble tarts – Place 2/3 of the halved raspberries onto the base of each tartlet shell. Divide the almond cream evenly between the tartlet shells, filling to just below the top of the rim. Gently spread into an even layer using the back of a teaspoon.\r\n3. Top each tartlet with 3 whole raspberries and the remaining halved raspberries, cut face down. Gently press them into the almond cream so they\'re just slightly embedded.\r\n4. Bake – Place tartlets on a tray and bake for 30 minutes, turning the tray halfway through, until the almond cream is puffed, lightly golden and just set in the centre. Remove from the oven and cool completely in the tartlet tins.\r\n5. Before serving, brush with apricot jam glaze to make it shiny and sprinkle chopped pistachios around the rim of each tartlet. Enjoy!', '2026-09-04 00:32:35', '2026-09-04 00:32:35', 2),
(9, 'Lemon Delicious Pudding', 'Beverage', 'Bake', 'ABBREVIATED RECIPE\r\n1. Melt butter, whisk in sugar, vanilla and zest. Whisk in yolks and lemon juice. Whisk in flour, then milk. Beat whites to stiff peaks, fold into batter. Bake in 5- 6 cup dish in water bath at 180°C/350°F (160°C fan) for 35 min (ramekins 30 min).\r\n\r\nFULL RECIPE\r\n1. Preheat oven to 180°C/350°F (160°C fan-forced).\r\n2. Baking vessels (Note 1) – You will need a 5 to 6 cup ceramic or glass baking dish (1.25 – 1.5 litres / quarts), or 6 x 200 ml / 7oz ramekins. No need to grease it.\r\n3. Barely melt butter – Put the butter cubes in a heatproof bowl and microwave in 20 second increments until almost melted. Then whisk by hand to finish melting using the residual heat – it will look milky rather than a yellow oil. (Note 2)\r\n4. Make batter – Add the sugar, vanilla and lemon zest into the butter. Whisk to combine. Add lemon juice and egg yolks, whisk to combine. Add flour and whisk until lump free. Add milk and whisk. The batter will be very thin!\r\n5. Beat whites – In a separate bowl, beat the egg whites until stiff using a handheld beater or stand mixer fitted with the whisk attachment. You want upright rather than floppy Santa hats!\r\n6. Fold through a big scoop of the fluffed egg whites into the batter using a rubber spatula. Then add the remaining egg whites in and fold through, don\'t stir vigorously (Note 3 for what I mean by this). Little lumps of egg whites is fine.\r\n7. Fill – Gently pour the batter into the baking dish and put it in a larger roasting pan. Ramekins: Use a ladle, and make sure to scoop from the bottom so every ramekin gets even amounts of foamy batter (which sits on the surface), this turns into the cake. Fill to 1 cm / 0.2\" from the rim. Transfer to a pan for water bath.\r\n8. Bake in water bath – Fill pan with boiling water until it comes halfway up the side of the baking dish. Bake 35 minutes for a single dish or 30 minutes for ramekins, until the surface is golden (it will feel jiggly if you prod it because of the sauce underneath).\r\n9. Rest for 5 minutes, then dusting with icing sugar. Scoop out to serve, ensuring everyone gets their share of the lemon custard sauce! Top with a dollop of whipped cream or creme fraiche, and decorate with little lemon slices, raspberry and mint sprig if desired.', '2026-09-04 00:50:00', '2026-09-04 00:50:00', 2),
(10, 'Country Pork Meatballs with Onion Gravy', 'Meat', '', '1. Meatball mixture – Put the meatball ingredients in a bowl and mix well with your hands until combined.\r\n2. Roll – Portion and roll into 20 meatballs, 2 1/2 tbsp each (I use an ice cream scoop to portion onto a tray, then roll with hands to finish).\r\n3. Brown outside – Heat the oil on medium high in a large non-stick pan. Brown the meatballs – I usually do 3 to 4 sides, rolling with 2 spoons, taking about 6 to 7 minutes. Keep the inside raw as we will finish cooking in the gravy. Remove meatballs out back onto the tray.\r\n4. Sauté onion – Add the butter and let it melt. Turn the heat up to high and add the onion. Cook for 3 minutes or until floppy, then add the garlic and cook for another 1 minute (it smells amazing!).\r\n5. Thicken gravy – Add the flour and stir for 1 minute. While stirring, slowly pour in half the stock. As the flour mixture dissolves in and the stock heats up, it will start to thicken and become like a paste coating the onion. Then pour in the remaining beef stock, Worcestershire sauce, salt, pepper and dark soy or gravy browner (if using). Mix to combine.\r\n* This method helps to ensure your gravy is lump free! *\r\n6. Simmer with meatballs – Return the meatballs into the gravy and bring it to a simmer. Let it cook for 5 minutes until the gravy thickens into a thin gravy consistency, rolling the meatballs every now and then. The gravy will thicken more as it cools, while serving and waiting to eat, so don\'t take it too far now.\r\n7. Serve the meatballs over mash, sprinkled with a pinch of parsley if using.', '2026-09-04 00:56:58', '2026-09-04 00:56:58', 2),
(11, 'Fried Rice', 'Rice', 'Fry', '1. Heat oil – Heat about 1 1/2 tbsp oil in a wok or 2 tbsp oil in a skillet over high heat until smoking.\r\n2. Add onion, garlic and bacon. Cook until bacon is light golden – about 1 1/2 minutes.\r\n3. Add vegetables (still frozen is fine). Cook for 2 minutes so they defrost and water evaporates.\r\n4. Add rice and Sauce ingredients. Cook for 1 1/2 minutes until liquid evaporates.\r\n5. Scramble egg – Shove rice to the side of the wok / skillet. Add 1/2 tbsp oil into the cleared space, shift wok so the heat is centred over the cleared space. Pour in egg then scramble – cook it through properly, don\'t \"soft scramble\".\r\n6. Serve – Add green onion then stir the egg into the rice. Remove from heat and serve immediately!', '2026-09-04 01:00:39', '2026-09-04 01:00:39', 2),
(12, 'Tequila Sunrise', 'Beverage', '', '1. Pour tequila and orange juice in a tall glass. Scale up recipe as required for your glass side (1 part tequila to 3 parts OJ)!\r\n2. Mix, then fill with ice.\r\n3. Drizzle grenadine down the side of the glass over the back of a teaspoon (see video). Do not mix!\r\n4. Garnish with orange slice and Maraschino cherry. Serve immediately!', '2026-09-04 01:05:19', '2026-09-04 01:05:19', 3),
(13, 'Mojito', 'Beverage', '', '1. Place lime juice, rum and sugar syrup in tall glass. Use a muddler (Note 4) to bruise the mint to release flavour.\r\n2. Fill glass with ice, pour over rum and soda water, then stir.\r\n3. Garnish with lime slice and mint leaves. Serve immediately!', '2026-09-04 01:08:18', '2026-09-04 01:08:18', 3),
(14, 'Singapore Noodles', 'Noodles', 'Fry', '1. Combine the Sauce ingredients in a small bowl and mix.\r\n2. Place rice vermicelli noodles in a large bowl filled with boiled water and soak as per packet instructions. Drain and set aside.\r\n3. Heat 1 tbsp of oil in a wok or heavy based fry pan over medium heat. Add the shrimp/prawns, cook until just cooked – about 2 1/2 to 3 minutes. Remove and set aside.\r\n4. Add the egg and spread it out to make a thin omelette. Once set, use a spatula to roll it up, remove from the wok and slice (while still rolled up).\r\n5. Return the wok to medium heat and add the remaining 1 tbsp of oil. Add the garlic, ginger and onion, cook for 2 minutes until onion is slightly softened.\r\n6. Add capsicum and cook for 1 minute.\r\n7. Add noodles and Sauce, give it a few tosses. Then add the egg, pork,  shrimp/prawns, chillies (if using). Toss until the sauce coats all the noodles and everything is heated through – about 1 to 2 minutes.\r\n8. Serve immediately.', '2026-09-04 01:12:56', '2026-09-04 01:12:56', 3),
(15, 'Mee Goreng – Indonesian noodles', 'Noodles', 'Fry', '1. Mix the Sauce in a bowl.\r\n2. Prepare noodles per packet directions just before cooking.\r\n\r\nEgg Ribbons:\r\n1. Heat 1 tbsp oil in a large skillet over medium heat. Pour in egg, swirl to coat base. Cook 1 minute until mostly set, then flip (do your best!).\r\n2. Slide onto cutting board, roll up into loose “wrap”. Slice into 1cm/ 1/3″ thick pieces – you now have egg ribbons!\r\n\r\nCooking:\r\n1. Heat remaining 1 tbsp oil in same skillet over HIGH heat.\r\n2. Add garlic and chicken, cook until half surface turns white.\r\n3. Add prawns and cook for 1 minute until chicken is mostly cooked.\r\n4. Add cabbage and bean sprouts, toss for 1 minute until a bit wilted.\r\n5. Add noodles, green onions and Sauce, toss for 1 – 2 minutes until Sauce reduces and noodles caramelise a bit.\r\n6. Toss through egg ribbons and serve immediately!', '2026-09-04 01:19:42', '2026-09-04 01:19:42', 3),
(16, 'Tres Leches Cake', 'Dessert', 'Bake', 'Cake:\r\n1. Preheat the oven to 180°C/350°F (160°C fan-forced). Grease a 23 x 33cm / 9 x 13\" metal pan with butter (not a glass or ceramic one, and do not line with paper).\r\n2. Dry ingredients – Whisk the flour, baking powder and salt in a bowl. Set aside.\r\n3. Beat eggs 10 minutes – Put the eggs, sugar and vanilla in the bowl of a standmixer fitted with the whisk attachment. Beat on medium high for 10 minutes – it will become pale yellow and fluffy. (Or use an electric beater on high for 10 minutes – just alternate arms if they get tired!)\r\n4. Add flour mixture and milk – Reduce the speed to low. With the mixer going, slowly add half the flour mixture, then all the milk, then remaining flour mixture. Stop beating as soon as most of the flour is incorporated. Then use a rubber spatula to mix the batter, scraping the base well, just to ensure everything is properly combined. Don\'t mix unecessarily long, you will deflate the batter!\r\n5. Bake – Pour the batter into the prepared pan. Bake for 25 minutes or until a skewer inserted into the centre comes out clean. Cool 30 minutes before poking and soaking.\r\n\r\nPoke and soak!\r\n1. Whisk the 3-Milk ingredients in a large bowl or very large jug (1.5L/quarts) until the condensed milk is mixed through.\r\n2. Poke – Use a thin chopstick, poke lots of holes all the way down to the base of the pan. I do around 130 – 13 rows of 10!\r\n3. Soak – Slowly pour the milk mixture all across the top in about 3 additions, giving it a minute or two between pours so it has time to soak in rather than pooling. Pour with even soaking coverage in mind – eg if it is pooling on the sides because the cake is sloped, concentrate more on the centre and pour slowly.\r\n4. Refrigerate at least 4 hours, or even overnight, to allow the milk mixture to disperse throughout the cake.\r\n\r\nAssemble to serve – day of:\r\n1. Whip cream – Beat the cream, sugar and vanilla using the stand mixer (whisk attachment) or electric beater until it is firmly whipped.\r\n2. Cream and cinnamon – Spread the cream all over the top of the cake. (If you stabilise the whipped cream, you can top with cream the day before. I use McKenzie\'s Cream Stabiliser for this). Sprinkle with cinnamon – do this from a height using a fine sieve, for the most even coverage.\r\n3. Cut into 12 very generous or 20 sensible pieces. Serve out of the pan.', '2026-09-04 01:26:23', '2026-09-04 01:26:23', 3),
(17, 'Family Meat Pie', 'Meat', 'Bake', '1. Preheat oven to 180°C/350°F (160°C fan).\r\n2. Brown beef: Sprinkle beef with 3/4 tsp salt and 1/2 tsp pepper. Heat oil in a large heavy based pot over high heat. Brown beef aggressively in 2 to 3 batches (do not crowd pot, else it gets watery instead of browning). Then remove beef into a big bowl.\r\n3. Wipe down pot: Wipe pot clean of burnt bits, if needed.\r\n4. Cook bacon: Cool pot, add bacon. Place pot back onto medium heat. When you see some fat starting to melt, turn heat up to medium high and cook bacon until golden. Then remove into bowl with beef.\r\n5. Cook mushrooms: Melt 30g/ 2tbsp butter in the pot. Cook mushrooms until golden with a pinch of salt and pepper. Remove into separate bowl with slotted spoon.\r\n6. Cook other vegetables: Add onion, garlic, carrot and celery then cook for 5 minutes until onion is soft and sweet, not too golden. Add oil if needed, but bacon fat + residual butter should be enough.\r\n7. Oven slow cook: Add beef, bacon, Guinness, water, stock, 1/4 tsp salt and 3/4 tsp pepper. Stir then bring to simmer. Cover with lid, then transfer to oven for 1 hour.\r\n8. Add mushrooms, then continue cooking in the oven for a further 1 hour. Meat should be starting to be tender at this stage.\r\n\r\nThicken Sauce and Cool:\r\n1. Stove reduce: Remove pot from oven. Remove lid, then simmer on low heat for 20 minutes to reduce sauce. Meat should now be \"fall-apart-tender\" but just holding form (not disintegrating).\r\n2. Sauce thickener (Beurre Manié): Mix together butter and flour until smooth.\r\n3. Thicken sauce: Stir Beurre Manié into sauce. Once melted, leave on the stove for another 2 minutes. Sauce should be thicker than a normal stew, like a honey consistency. Sauce will not thicken any more in oven, so make it exactly what you want – Note 7. Also, there will be more sauce than you expect for a pie – some gets absorbed by pastry (but won\'t make it soggy).\r\n4. Cool: Cover pot with lid, then let it cool completely, preferably overnight. \r\n\r\nAssemble and bake:\r\n1. Shortcrust base: Make and blind bake Shortcrust Pastry per that recipe using a 23cm/9” pie dish, whether using homemade or store bought. Then let it cool for at least 15 minutes (stays crispier).\r\n2. Preheat oven: Turn oven up to 200°C/390°F (180°C fan).\r\n3. Fill pie: Bring filling to room temp, do not use fridge cold.  Fill pie with filling (use it all, pack it in a level surface or have slight mound).\r\n4. Puff pastry lid: Partially thaw puff pastry (do not cut). Brush lip of pie crust base with egg, then top with puff pastry sheet. Trim excess with scissors, press to adhere to edges. Then press the tip of a fork around the edge to make little crimps (to further adhere + decorative).\r\n5. Egg wash: Brush top with remaining whisked egg, then make a 2.5cm / 1\" X incision in middle to allow steam to escape (stops lid doming).\r\n6. Bake: Bake 45 – 50 minutes until top is super golden. Rest 5 minutes. Brag in comments below that you made this magnificent pie. Save Nagi a slice. Then serve remainder with ketchup or Aussie tomato sauce!', '2026-09-04 01:39:53', '2026-09-04 01:39:53', 4),
(18, 'Xinjiang Cumin Lamb Stir Fry', 'Meat', 'Fry', '1. Marinade – Combine lamb, soy sauce, Chinese cooking wine, salt, baking soda and cornflour in a mixing bowl. Mix well then set aside for marinade for 30 minutes (counter fine).\r\n2. Spice mix – Mix the ingredients in a small bowl.\r\n3. Cook lamb – Heat 3 tablespoons of the oil in a large non-stick skillet (30cm/1\") over medium-high heat until hot. Add half the lamb and spread out in a single layer. Leave for 30 seconds then, using 2 wooden spoons, toss for a further 1 minute until the lamb is slightly golden. Remove onto a plate then repeat with remaining lamb (you shouldn\'t need more oil).\r\n4. Sauté aromatics – Heat the remaining 1 tablespoon of oil. Add the dried chilli, ginger and garlic. Stir for 10 seconds to release flavour, then add the onion. Cook for 2 minutes until the onion just starts to soften.\r\n5. Spiced lamb – Add the cooked lamb then sprinkle the spice mix over. Toss well to evenly coat.\r\n6. Finish dish – Add the cilantro, sesame seeds and toss. Serve over rice! (Note: the dried chillies are not meant to be eaten.)', '2026-09-04 01:45:42', '2026-09-04 01:45:42', 4),
(19, 'Baked Mushroom Rice', 'Rice', 'Bake', '1. Preheat oven to 180C/350F.\r\n2. Place mushrooms in a large bowl. Pour over hot melted butter, add garlic, salt and pepper. Toss well.\r\n3. Place all the Rice ingredients in a baking pan – 22 x 33 cm / 9 x 13″. Mine is 30 x 24 cm / 12 x 9.5″ – don’t need to be exact here, but don’t stray too much from pan size.\r\n4. Mix and shake the pan to spread the rice out evenly.\r\n5. Spread the mushrooms over the rice – they will be partially submerged but should pretty much cover the whole surface area (to be the “lid” while the rice cooks).\r\n6. Drizzle over olive oil.\r\n7. Bake for 35 – 40 minutes or until mushroom is golden. Remove from oven and rest for 5 minutes.\r\n8. Finishes: Add extra butter (if using) and scallions. Toss through rice. Serve!', '2026-09-04 01:49:10', '2026-09-04 01:49:10', 4),
(20, 'Garlic cheese pizza', '', 'Bake', '1. Preheat oven to 250°C / 480°F (230°C fan). Allow time to get it nice and hot!!\r\n2. Garlic infused oil – Mix olive oil and garlic in a small bowl. Set aside to infuse with flavour for 10 minutes.\r\n3. Pizza base – Make and roll out chosen pizza base, stretch onto pan.\r\n4. Top – Spread oil (and all garlic) onto the base, leaving the crust baked. Sprinkle with salt, parmesan then mozzarella. (If using no-yeast base, spray/brush exposed crust with olive oil.)\r\n5. Bake 8 minutes, turning after 4 minutes, or until the the cheese has golden spots. Cut and eat, stat!', '2026-09-04 01:52:21', '2026-09-04 01:52:21', 4),
(21, 'Fried Chicken', 'Meat', 'Deep Fry', 'Buttermilk Marinade Chicken:\r\n1. Mix Marinade in a bowl until salt dissolves.\r\n2. Pour over chicken in ziplock bag, massage to coat chicken. Press out excess air, seal, refrigerate 12 to 24 hours, turning once or twice.\r\n3. Pour chicken and marinade into large bowl.\r\n\r\nBreading mixture:\r\n1. Whisk together Breading and all KFC Secret Herbs & Spices.\r\n2. Drizzle 4.5 tablespoons of Marinade into flour mixture. Use fingers to rub in so you get lots of pea sized lumpy bits all throughout (this creates extra super crunchy craggy bits).\r\n3. Spread out in a shallow dish or pan (easier to work with).\r\n\r\nPrepare to cook (work in specified order of steps):\r\n1. Preheat oven to 80°C/175°F and place rack on tray – to keep chicken warm. (Note 3)\r\n2. Add oil to a wide, heavy based pot to a depth of 6 cm / 2.5 ” (my 26cm/10.5″ cast iron pot = 1.75L/quarts oil )\r\n3. Heat oil over medium to medium high heat to 180°C/350°F – maintain temp as best you can .\r\n\r\nBreading:\r\n1. Cooking order: Start with thighs and drumsticks, wings next and cook breast last. .\r\n2. Squidge a piece of chicken in remaining marinade, place in flour.\r\n3. Coat well, pressing very firmly to adhere. Transfer to plate.\r\n4. Coat 2 or 3 more pieces – just for one cooking batch, covering oil surface in single layer. \r\n\r\nFrying:\r\n1. Carefully place chicken in oil – it will bubble energetically but it will not spit.\r\n2. Once chicken is in, oil temperature should drop to 150°C/300°C – adjust heat to target this.\r\n3. DO NOT TOUCH chicken for 2 minutes – to let the crust bond with the chicken skin. After this, you can move them around but oil should be deep enough that you do not need to flip (but you can if you want!).\r\n4. Thighs and drumsticks – cook for 8 minutes (wings for 5 minutes), or until deep golden brown and internal temperature at thickest part is 75°C / 167°F.\r\n5. Breast – fry for 6 minutes or until internal temperature at thickest part is 65°C / 150°F (time depends on size).\r\n6. Place onto rack and keep warm in oven. Repeat with remaining chicken, coating each batch just prior to cooking.\r\n7. Serve immediately!\r\n8. Classic sides: Coleslaw, KFC copycat potato and gravy, steamed or grilled corn, cornbread or soft rolls, fries, potato salad, Southern Baked Beans!', '2026-09-04 01:58:43', '2026-09-04 01:58:43', 4),
(22, 'Butter Cake (sponge cake)', 'Dessert', '', '1. Preheat oven to 180C/350F (standard) or 160C/320F (fan / convection). Put the rack in the middle of the oven.\r\n2. Butter 2 x 20cm / 8″ cake pans (Note 2). Line the base with baking paper.\r\n3. Place Wet ingredients in a bowl and whisk to combine.\r\n4. Place Dry ingredients in a bowl and use a handheld beater on speed 1 (slowest) to quickly whisk.\r\n5. Add 1/3 of the butter, then put the beater whisk in the butter, and mix using speed 1. Once the butter is incorporated a bit, speed up to 5 and whisk for 10 seconds. \r\n6. Add another 1/3 of the butter then repeat, then add remaining butter and repeat again. It should look like wet sand (see video / photos in post).\r\n7. Add half the Wet mixture, beat until incorporated. Add remaining Wet mixture, then beat on speed 5 (medium) until almost completely smooth.\r\n8. Divide between cake pans, smooth surface (it levels out in the oven), then bake for 25 minutes.\r\n9. A skewer inserted into the middle should come out clean but moist.\r\n10. Cool on cooling rack for at least 15 minutes then remove cake from pan.\r\n\r\nFrosting / Decorating with Strawberries & Cream:\r\n1. Optional: Use a serrated knife (I use a bread knife) to cut the top off each cake to make it completely flat. This makes neat layers when you cut into the cake.\r\n2. Place cream, vanilla and sugar in a bowl. Beat on high with a handheld beater or stand mixer until firm peaks form.\r\n3. If piping little swirls around the edge like in the photos, transfer 1 cup of cream into a piping bag fitted with a large star nozzle.\r\n4. Place a cake on a serving platter. Spread a thin layer of cream over the top.\r\n5. Cover with strawberries, cut side down.\r\n6. Top with 1/3 of the cream.\r\n7. Place 2nd cake on top. Cover top and sides with remaining cream. Pipe cream around the edge.\r\n8. Decorate with remaining strawberries, as desired.', '2026-09-04 02:07:18', '2026-09-04 02:07:18', 5),
(23, 'Sticky Date Pudding', 'Dessert', '', '1. Preheat oven to 180°C/350°F (160°C fan-forced).\r\n2. Grease 7 pudding moulds with butter or grease and line a 20 cm / 8″ square cake pan with overhang.\r\n\r\nMashed Dates:\r\n1.Place dates in a bowl, sprinkle over baking soda. Pour over boiling water. Stand 10 minutes, then mash well with a potato masher (or fork) until it resembles sloppy porridge (see video for texture / thickness). \r\n\r\nBatter:\r\n1. Place butter and sugar in a bowl. Beat until combined and smooth.\r\n2. Add eggs, beat until incorporated.\r\n3. Add flour then sprinkle baking powder across the surface. Mix until flour is incorporated.\r\n4. Add dates, mix quickly until dates are well incorporated into the batter. Follow directions to make one pudding or individual ones.\r\n\r\nOne Pudding:\r\n1. Pour into cake pan, smooth surface. Bake 35 minutes or until skewer inserted into the centre comes out clean.\r\n2. While still hot, poke about 40 holes all over the surface using a skewer. Pour over 1/2 cup Butterscotch Sauce, leave to soak for 10 minutes.\r\n3. Use overhang to lift cake out. Cut, serve warm with remaining warm sauce and ice cream or cream.\r\n\r\nBaking Individual Puddings:\r\n1. Pour batter into pudding moulds, only fill 2/3 of the way up.\r\n2. Bake for 25 minutes, or until skewer inserted into the centre comes out clean.\r\n3. While still hot, poke about 10 holes on the surface of the pudding. Spoon over 1 tbsp of Butterscotch Sauce per Pudding. Leave to soak 10 minutes.\r\n4. Turn pudding moulds upside down on serving plate. Serve warm with remaining warm sauce and ice cream or cream.\r\n\r\nButterscotch Sauce:\r\n1. Place ingredients in a saucepan over medium heat. Once butter is melted, stir, then bring to simmer.\r\n2. Simmer for 2 minutes, stirring once, then remove from heat. Serve warm.', '2026-09-04 02:13:06', '2026-09-04 02:13:06', 5),
(24, 'Espresso Martini', 'Beverage', '', '1. Place the vodka, kahlua, and espresso in a cocktail shaker with ice.\r\n2. Shake vigorously 10 times, then pour briskly into a cocktail glass. (Scrape out foam inside if necessary)\r\n3. Garnish with 3 coffee beans and serve immediately.', '2026-09-04 02:18:27', '2026-09-04 02:18:27', 5),
(25, 'Curried Rice', 'Rice', 'Fry', '1. Rinse rice until water runs pretty clear, then drain well. (Note 4)\r\n2. Melt butter in a small to medium pot (or large saucepan) over medium high heat.\r\n3. Add garlic and ginger, cook 30 seconds. Add onion and cook for 2 minutes until partly translucent.\r\n4. Add carrot and cook for 2 – 3 minutes until softened and sweet.\r\n5. Add rice and stir to coat all the grains in the oil.\r\n6. Add Spices and mix to coat the rice.\r\n7. Add broth, peas, salt and pepper, stir. If any rice is protruding above the surface, poke it under the liquid.\r\n8. When the entire surface of the liquid is simmering, stir once, place lid on and immediately turn heat down to LOW.\r\n9. Cook for 14 minutes, do not peek while cooking!\r\n10. Lift lid slightly and quickly tilt pot to check to ensure liquid has been absorbed. Clamp lid back on and remove from heat.\r\n11. Stand for 10 minutes, undisturbed.\r\n12. Use a rubber spatula to gently fluff the rice. (Note 6)\r\n13. Add most of the cashews and coriander, and stir through.\r\n14. Transfer to serving bowl, sprinkle with remaining cashews and coriander. See in post for serving ideas.', '2026-09-04 02:26:18', '2026-09-04 02:26:18', 5),
(26, 'Garlic Noodles', '', '', '1. Noodles – Cook the noodles in a large saucepan per packet directions. Scoop out ~1/2 cup cooking water. Strain noodles and set aside.\r\n2. Sauce – Melt butter in the same saucepan over medium heat. Add garlic and cook, stirring until soft. Add oyster sauce, fish sauce, Maggi seasoning and 1/4 cup cooking water. Stir to combine.\r\n3. Toss – Add cooked noodles, parmesan and green onion. Toss until the noodles are all coated, and the sauce is not pooled in the bottom of the saucepan. Add more cooking water 1 tbsp at the time, if needed to loosen the noodles.\r\n4. Serve immediately!\r\n5. Serving suggestion: fried egg and broccolini cooked with the noodles*, tossed with Asian Sesame Dressing you always have in your fridge. \r\n* Broccolini takes about 3 minutes, so put it into the water before/after/with the noodles depending on the noodle cooking time.', '2026-09-04 02:31:42', '2026-09-04 02:31:42', 5),
(27, 'Roasted Vegetables', 'Vegetable', 'Bake', 'Cutting vegetables:\r\n1. Potatoes – Cut in half. (For large, cut into 3 or 4)\r\n2. Carrots – Cut into 3cm / 1.2\" triangles on the diagonal.\r\n3. Parsnip – Cut into 4cm / 1.5\" lengths. Then cut into batons / chunks so they are roughly equal size (see diagram in post).\r\n4. Red onion – Cut in half, then cut each half into 4 wedges. Then in cut into 3 or 4 so you get 2cm/ 0.8\" squares.\r\n5. Smashed garlic – Place side of knife on unpeeled garlic clove. Hit firmly with palm of hand so the garlic bursts open a bit but mostly stays in tact.\r\n\r\nRoasting:\r\n1. Preheat oven to 200°C / 390°F (180°C fan).\r\n2. Onion – Toss onion in one bowl with 1 tablespoon oil, and a pinch of the salt and pepper. Set aside – we add these later.\r\n3. Other vegetables – Put all other vegetables, thyme and garlic in a separate bowl. Tear sage leaves and stems with hands, add into bowl. Toss with remaining oil, salt and pepper. Spread on a large baking tray.\r\n4. Roasting – Roast 30 minutes. Add onion, toss vegetables. Roast for a further 1 hour, tossing halfway, until cooked through with golden edges.\r\n5. Garnish & serve – Sprinkle with parsley and serve immediately! If you want a sauce for serving (especially if having this as a meal rather than side), I recommend Lemon Yogurt Sauce – drizzle, dollop or dip as you go.', '2026-09-04 02:41:15', '2026-09-04 02:41:15', 6),
(28, 'Sizzling Ginger Steamed Fish', 'Meat', 'Steam', '1. Preheat oven to 200°C/400°F (180°C fan).\r\n2. Prepare parcel – Place a 2 x 25cm / 10\" piece of foil on a work surface. Top with a piece of parchment/baking paper slightly smaller. Place fish on paper.\r\n3. Season fish & wrap – Sprinkle each side of the fish with a SMALL pinch of salt and pepper. Drizzle the top of each fish with 1/2 tsp sake. Form a parcel – make a parcel with the paper first, then the foil. (See video or step photos).\r\n4. Bake – Place parcels on a tray. Bake for 12 minutes or until the internal temperature is 55°C/130°F (I pierce thermometer through foil) or the fish flesh flakes (open to check). Thin fish cooks fast when enclosed!\r\n5. Rest 3 min – Put each parcel on a plate and unwrap, folding down the sides to create a “boat” that will catch the sauce that you can squidge the fish in. Rest for 3 minutes – heat the oil while it rests.\r\n6. Heat oil until hot in a tiny saucepan or small pan over medium heat.\r\n7. Sizzle! Top the fish with green onion, ginger and chili. 8. Drizzle with soy and sesame oil. Pour oil all over the green onion and ginger – it will sizzle dramatically!\r\n8. Serve immediately. Eat fish out of foil, squidging the flaky pieces well in the sauce before eating. See post for what I served it with!', '2026-09-04 02:45:13', '2026-09-04 02:45:13', 6),
(29, 'Boiled eggs', '', 'Boil', '1. Water level 3cm/1\" – Fill the saucepan with enough water so it will cover the eggs by 3cm / 1\" or more.\r\n2. Boil first then add eggs – Bring to a rapid boil over high heat. Using a slotted spoon, gently lower fridge-cold eggs into the water.\r\n3. Lower heat – Reduce the heat slightly to medium high – water should still be bubbling but not so much the eggs are being bashed around so roughly they crack. (Note 3)\r\n4. Start the timer once all the eggs are in.\r\n– Dippy solders: 3 minutes (can\'t peel)\r\n– Runny yolks: 6 minutes\r\n– Soft boiled: 8 minutes\r\n– Hard boiled: 10 minutes\r\n5. Cool 10 minutes – Remove eggs using a slotted spoon into a large bowl or sink filled with plenty of cold tap water to cool the eggs. (Ice – Note 4) Cool 10 minutes.\r\n6. Peel from base in water – Crack the base of the shell by tapping it on the counter, then peel under water from the base (it\'s easier).\r\n7. Storing – Hard boiled eggs can be stored in the fridge for up to 7 days (peeled or unpeeled). Freezing not recommended (whites go weird).', '2026-09-04 02:49:25', '2026-09-04 02:49:25', 6),
(30, 'Siu Mai', 'Meat', 'Steam', 'Filling:\r\n1. Place pork, salt, soy sauce, rice wine, sugar with the pork meat/mince in a large mixing bowl. Mix vigorously with a spoon or use your hands until it becomes pasty (initially it will be crumbly) – about 30 seconds.\r\n2. Add mushrooms, prawns and green onions, mix until just dispersed (don’t crush the prawn meat).\r\n\r\nMaking Siu Mai :\r\n1. Form an “O” with your forefinger and thumb.\r\n2. Place a wonton wrapper over the “O”. Push in 1 heaped teaspoon of Filling and push down into the “O” hole.\r\n3. Use a butter knife to smear more Filling into until level with edge of wonton.\r\n4. Place on work surface and push down to flatten base and use fingers to shape into a round.\r\n\r\nSteaming Dumplings:\r\n1. Line a 30cm/12\" bamboo steamer (or stove steamer) with baking paper with holes in it (Note 9)\r\n2. Fill a wok big enough to hold steamer with about 2 cups of water (Note 10). Bring to rapid simmer over medium high heat.\r\n3. Place Siu Mai in steamer (20 – 25 fits). Place lid on, place on wok over simmering water.\r\n4. Steam 8 minutes, or until internal temperature of dumplings is 75°C/165°F. (If yours are bigger due to larger wonton wrappers are bigger, they will take longer).\r\n5. Remove steamer from wok. Remove lid and place a tiny bit of roe in the middle of each dumpling.\r\n6. Serve immediate with dipping sauce!\r\n\r\nSiu Mai Dipping Sauce:\r\n1. Provide soy sauce, Chinese black vinegar or normal white vinegar, Chinese chilli paste (or Sriracha or other chilli). Let people mix their own to their taste (I do: 3 parts soy, 1 part vinegar, as much chilli as I think I can handle).', '2026-09-04 02:53:21', '2026-09-04 02:53:21', 6),
(31, 'Chocolate Covered Strawberries', 'Dessert', '', '1. Line a tray with baking paper (parchment paper).\r\n2. Place chocolate in a microwave proof bowl.\r\n3. Microwave on high in 30 second bursts, stirring in between, until smooth (see video).\r\n4. Pick up a strawberry by its stem, or gather up the leaves around the stem to get a grip hold on the strawberry.\r\n5. Dip into the chocolate, rolling to coat most of it (see video), the place onto the tray.\r\n6. Repeat with remaining strawberries.\r\n7. If using coconut / nuts or other coating, dip into the coating then lay on tray.\r\n8. Refrigerate for 30 minutes or until chocolate is firm.\r\n9. Best served within 12 hours of making.', '2026-09-04 02:55:56', '2026-09-04 02:55:56', 6),
(33, 'Chocolate Mousse', 'Dessert', '', 'Instructions\r\nFor reliable results, work at a steady pace so your whipped egg whites and cream do not get too warm!\r\nSeparate eggs and yolks while eggs are cold. Place whites in a large bowl and yolks in a small bowl. Leave whites while you prepare other ingredients. (Note 4)\r\nWhisk yolks until uniform.\r\nMelt chocolate and butter – Place chocolate in a microwave-proof bowl with the butter. Melt in the microwave in 20 second bursts, stirring in between, until smooth. (Stir in optional flavourings at this point, but read Note 6 first). Set aside to cool slightly while you proceed with other steps – we want it at room temperature but still pourable.\r\nWhip cream – Beat cream until stiff peaks form, being careful not to over-whip (see video).\r\nWhip whites – Clean the whisks. Add sugar into the egg whites bowl. Beat until firm peaks form. GOAL – flopping \"elf hat\"! (see video and Note 5 for what this means).\r\nFold together all ingredients:\r\nYolks and cream – Fold egg yolks into cream using a rubber spatula – 8 folds max. Some streaks is fine.\r\nCheck chocolate temperature – The chocolate should be cooled to room temperature but still runny (minimum 35°C / 95°F; ideal 40°C / 104°F). If too cool or thick, microwave in burst of 5 seconds at a time until runny.\r\nChocolate into cream – Pour chocolate into cream yolk mixture. Fold through – 8 folds max. Some streaks here are ok.\r\nFold in egg whites – Add 1/4 of beaten egg whites into chocolate mixture. Fold through until incorporated – \"smear\" the spatular across surface to blend white lumps in – aim for 10 folds. \r\nPour chocolate mixture into egg whites. Fold through until incorporated and no more white lumps remain – aim for 12 folds max, but ensure there are no obvious egg white patches.\r\nChill in fridge – Divide mixture between 4 small glasses or pots. Refrigerate for at least 6 hours, preferably overnight.\r\nTo serve, garnish with cream and chocolate shavings. Raspberries and a tiny sprig of mint for colour would also be lovely!\r\nRecipe Notes:\r\nRaw eggs note – required to make real chocolate mousse, the classic French way. It is not possible to achieve the same result without using eggs, despite what other recipes promise – and I’ve tried many. It will either be denser, lack the luscious mouthfeel, be like eating whipped cream which leaves a film of fat in your mouth, have a jelly-like texture, or is more like panna cotta. Read in post for more information. Note: raw eggs not advisable for pregnant women or babies to consume.\r\n1. Chocolate – Use 70% cocoa or bittersweet for best flavour, colour and texture. I use Lindt 70% (preferred), or Nestle Plaistow / Cadbury for everyday baking.\r\nUse cooking chocolate (baking aisle), not eating chocolate (candy aisle). It melts smoother and thinner, giving a silky mousse. Eating chocolate can seize and turn lumpy – except Lindt 70% (an eating chocolate), which works because it’s tempered chocolate.\r\nMilk or dark chocolate (semi-sweet chocolate) can also be used, but the mousse will be lighter in colour, less chocolatey and softer set.\r\n2. Cream: You must use full-fat cream that can be whipped – pure cream (35% fat), thickened cream (35% fat) or heavy cream (35 – 40% fat). Do not use pouring cream or dolloping cream that cannot be whipped – the label should state if the cream cannot be whipped. Low fat also won’t work here, the mousse won’t set properly.\r\n3. Chocolate Shavings: Use a small knife and scrape at a low angle on the flat side of a block of chocolate.\r\n4. Eggs tip: It’s easier to separate whites from yolks when eggs are cold, but whites at room temp fluff up better when closer to room temp. So separate the eggs when fridge cold then set aside while you prep the other ingredients to let the whites come to room temp a bit.\r\n5. Firmly whipped egg whites: Egg whites can be beaten to: soft peaks, firm and stiff peaks. We want the middle one – firm peaks. This is when you have a “elf hat” floppage at the top of the peak (see video). If it stands straight upright without the little hook then it’s stiff, not firm (still works fine but it won’t hold up as well after a few days in the fridge). If you do not get any type of peaks at all, then keep beating!\r\n6. Flavourings: Add liquor or other flavourings to the melted chocolate, making sure they’re at room temperature to avoid seizing. Stir in, cool as per recipe, and adjust to taste – but keep it to about 1 tbsp max or it may affect how the mousse sets.\r\nPro tip: Don’t add flavourings to plain melted chocolate – always mix it with something (like butter) first to prevent it turning grainy.\r\nStorage: Best within 2 days but keeps for a week in the fridge with only a slight reduction in aeration.\r\nNutrition per serving. Makes 4 x 1/2 cup (125ml) servings. It is quite rich!', '2026-09-06 01:46:04', '2026-09-06 01:46:04', 7);
INSERT INTO `recipes` (`recipe_id`, `recipe_name`, `category`, `cooking_method`, `step`, `created_at`, `updated_at`, `user_id`) VALUES
(34, 'Chocolate Cake', 'Dessert', 'Bake', 'Instructions\r\n\r\nPreheat oven to 180C°/350°F (160°C fan). Read Note 4 regarding shelf positions.\r\nGrease 2 x 22cm/9\" cake pans with butter, then line the base. (Note 3 re: springform pans and other pan sizes).\r\nBatter:\r\nSift flour, cocoa, baking powder and baking soda into a large bowl. Add Sugar and salt. Whisk briefly to combine.\r\nAdd eggs, milk, oil and vanilla. Whisk well to combine until lump free – about 30 seconds.\r\nAdd boiling water and whisk to incorporate. The batter is VERY thin (see video).\r\nPour batter into cake pans.\r\nBaking:\r\nBake for 35 minutes or until a wooden skewer inserted into the centre comes out clean. See Note 4 regarding cook time if pans are on different shelves.\r\nCool for 10 minutes, then turn out onto wire racks upside down (Note 5).\r\nCool completely before frosting. I frosted the cake with my Chocolate Buttercream Frosting (scale recipe up by 50%).\r\nRecipe Notes:\r\n1. Sugar – I use caster / superfine out of habit for all baking recipes, but regular is ok too.\r\n2. Regular cocoa powder works just fine here, but dutch processed will make it a slightly more intense chocolate flavour. I use regular for this cake.\r\n3. SPRINGFORM PAN (important): Even the best ones are not 100% leakproof so with very thin batters like with this cake, you will get a small amount of leakage. The best way to combat this is to “plug” the space where the sides meets the base with butter, and place a tray on the bottom of the oven to catch drips (don’t put cake pans on the tray, it affects heat circulation).\r\nOTHER PANS (use same oven temp per recipe):\r\nbundt pan – 50 minutes\r\nsingle 22cm/9″ pan – 40 to 45 minutes\r\n2 x 20cm / 8″ pans – 38 minutes\r\n3 x 20cm / 8″ pans – 32 minutes\r\n33 x 22 x 5 cm / 13 x 9 x 2″ rectangle pan – 35 – 40 minutes\r\nQuick way to make cake pan liner for base: take a piece of baking paper and fold in half, then quarters, then keep folding so it’s a small long triangle. Line up the pointy end with the middle of the cake pan, then snip the end off at the edge of the cake pan. Unfold and voila! A near perfect round cake pan liner that fits your pan perfectly!\r\n4. BAKING / SHELVES – If your oven is large enough for both cake pans to be on one shelf, place the shelf in the middle of the oven. If it’s not large enough, put one shelf 1/3 of the way down the oven, then the next shelf below it (check to ensure cake pan fits). If cakes are on separate shelves, take out the top one at 35 minutes per recipe, then move the bottom one up to the top shelf and bake for a further 5 minutes.\r\n5. I turn the cakes out upside down so the flat base becomes the surface used for frosting. Flat surface just looks nicer when you cut into the cake! This cake comes out pretty level, but if you want to be extra neat, feel free to level the cakes using a serrated knife.\r\n6. EASTER DECORATIONS as pictured in post and in the Easter Recipes post: baby chicks $2, speckled chocolate eggs and shredded paper all from Woolies. Chocolate basket made as follows: blow up balloon to the size you want the basket to be, place with tied end down in a rice bowl or something it fits in. Melt baking chocolate in microwave (about 1/2 cup chips/buttons), then transfer into small ziplock bag. Snip corner, then drizzle chocolate over exposed half of balloon. Let set in fridge, then carefully release air from balloon. Voila! Chocolate basket! Fill with shredded paper, eggs and chicks. (PS. Looking for a non-choc cake? Try this pastel blue Easter Cake, also charmingly topped with Easter eggs)!\r\n7. STORAGE: Keeps in an airtight container for up to 5 days and is still lovely and moist. Refrigerate if frosted and it’s very hot where you are. Freezing not ideal because it’s such a moist cake that it makes the crumb a bit wet so while it still looks like cake, when you eat it the texture is almost like chocolate pudding cake. Still tasty, just not as cakey as it should be.\r\n8. DIFFERENT COUNTRIES, different measures – This recipe will work with cup measures whether you are in Australia, US, Canada or anywhere else in the world (except Japan, please use weights provided).\r\nMeasuring cup sizes in the US and Canada are slightly different to the rest of the world, including Australia. While for most recipes, the difference is not enough to affect the outcome of the recipe, for baking recipes, it can mean the difference between success or an epic fail. I always test my cakes and cookies using both Australian (rest of world) and US cups to ensure it works for both. Usually it’s fine, such as this Chocolate Cake (either recipe has enough flex and/or difference is relative across the ingredients). If not, I provide ingredient measures for different countries (such as these Chewy Oatmeal Raisin Cookies).\r\n9. Nutrition is per serving, cake only, assuming 12 servings.', '2026-09-06 22:23:57', '2026-09-06 22:23:57', 1);

-- --------------------------------------------------------

--
-- 表的结构 `recipe_images`
--

DROP TABLE IF EXISTS `recipe_images`;
CREATE TABLE IF NOT EXISTS `recipe_images` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `recipe_id` int NOT NULL,
  `image_path` varchar(255) NOT NULL,
  PRIMARY KEY (`image_id`),
  KEY `recipe_id` (`recipe_id`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `recipe_images`
--

INSERT INTO `recipe_images` (`image_id`, `recipe_id`, `image_path`) VALUES
(2, 2, '../images/beef_rice_noodles.png'),
(3, 3, '../images/dirty_martini.png'),
(4, 4, '../images/one-pan_portuguese_chicken_and_potato_bake.png'),
(5, 5, '../images/choc_chip_peanut_butter_cookies.png'),
(6, 6, '../images/mushroom_ragu_pasta.png'),
(7, 7, '../images/broccoli_wedge_salad.png'),
(8, 8, '../images/raspberry_tartlets.png'),
(9, 9, '../images/lemon_delicious_pudding.png'),
(10, 10, '../images/country_pork_meatballs_with_onion_gravy.png'),
(11, 11, '../images/fried_rice.png'),
(12, 12, '../images/tequila_sunrise.png'),
(13, 13, '../images/mojito.png'),
(14, 14, '../images/singapore_noodles.png'),
(15, 15, '../images/mee_goreng_indonesian_noodles.png'),
(16, 16, '../images/tres_leches_cake.png'),
(17, 17, '../images/family_meat_pie.png'),
(18, 18, '../images/xinjiang_cumin_lamb_stir_fry.png'),
(19, 19, '../images/baked_mushroom_rice.png'),
(20, 20, '../images/garlic_cheese_pizza.png'),
(21, 21, '../images/fried_chicken.png'),
(22, 22, '../images/butter_cake.png'),
(23, 23, '../images/sticky_date_pudding.png'),
(24, 24, '../images/espresso_martini.png'),
(25, 25, '../images/curried_rice.png'),
(26, 26, '../images/garlic_noodles.png'),
(27, 27, '../images/roasted_vegetables.png'),
(28, 28, '../images/sizzling_ginger_steamed_fish.png'),
(29, 29, '../images/boiled_eggs.png'),
(30, 30, '../images/siu_mai.png'),
(31, 31, '../images/chocolate_covered_strawberries.png'),
(32, 33, '../images/recipe_6a9c555ce37003.42622215.webp'),
(33, 33, '../images/recipe_6a9c555ce3eb73.75488653.webp'),
(34, 34, '../images/recipe_6a9d777d069da2.73248828.webp'),
(35, 34, '../images/recipe_6a9d777d070b21.40028037.webp'),
(36, 34, '../images/recipe_6a9d777d0753c1.75137013.webp');

-- --------------------------------------------------------

--
-- 表的结构 `recipe_ingredients`
--

DROP TABLE IF EXISTS `recipe_ingredients`;
CREATE TABLE IF NOT EXISTS `recipe_ingredients` (
  `recipe_id` int NOT NULL,
  `ingredient_id` int NOT NULL,
  `amount` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`recipe_id`,`ingredient_id`),
  KEY `ingredient_id` (`ingredient_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `recipe_ingredients`
--

INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`) VALUES
(2, 2, '200 g'),
(2, 3, '1/2 tsp'),
(2, 4, '2 tsp'),
(2, 5, '2 tbsp'),
(2, 6, '200 g'),
(2, 7, '3'),
(2, 8, '1/2'),
(2, 9, '6-8'),
(2, 10, '1 1/2'),
(2, 11, '3 tbsp'),
(2, 12, '2 tsp'),
(2, 13, '1 tbsp'),
(2, 14, ''),
(3, 15, '75 ml'),
(3, 16, '15 ml'),
(3, 17, '15 - 30 ml'),
(3, 18, '3'),
(3, 19, '2 cups'),
(4, 20, '5'),
(4, 21, '3 1/2'),
(4, 22, '1 1/2'),
(4, 23, '1 1/2'),
(4, 24, '1/2'),
(4, 25, '1/4'),
(4, 26, '1 tbsp'),
(4, 27, '3/4 tsp'),
(4, 28, '1 1/2'),
(4, 29, '1 1/2'),
(4, 30, '700g'),
(4, 31, '1'),
(4, 32, '1'),
(4, 7, '6'),
(4, 33, '1/4 tsp'),
(5, 34, '100 g'),
(5, 26, '1/2 cup'),
(5, 35, '1/2 cup'),
(5, 36, '1/2 tsp'),
(5, 37, '1 tsp'),
(5, 27, '1/4 tsp'),
(5, 38, '1'),
(5, 39, '1/2'),
(5, 40, '1 1/4'),
(5, 3, '1 tsp'),
(5, 41, '150g'),
(6, 42, '20g'),
(6, 43, '1 cup'),
(6, 44, '1kg'),
(6, 45, '2 tbsp'),
(6, 34, '60g'),
(6, 46, '1'),
(6, 7, '3'),
(6, 47, '3 tsp'),
(6, 48, '1/4'),
(6, 27, '1 1/2'),
(6, 49, '1 tsp'),
(6, 50, '2'),
(6, 51, '3 tbsp'),
(6, 52, '1 cup'),
(6, 33, '1/2 tsp'),
(6, 53, '1/2 cup'),
(6, 54, '400g'),
(7, 55, '750g'),
(7, 27, '1/2 tsp'),
(7, 28, '2 tbsp'),
(7, 56, '150g'),
(7, 53, '3 tbsp'),
(7, 57, ''),
(7, 58, '1'),
(7, 59, '1/2 tsp'),
(7, 60, '1/2 tsp'),
(7, 61, '1 pinch'),
(7, 62, '2 tsp'),
(7, 63, '1'),
(8, 64, '6'),
(8, 65, '250g'),
(8, 34, '150g'),
(8, 35, '3/4 cup'),
(8, 66, '3'),
(8, 67, '1 2/3'),
(8, 68, '2 tbsp'),
(8, 69, '2 1/2 tbsp'),
(9, 34, '60g'),
(9, 35, '1 cup'),
(9, 70, '1 tbsp'),
(9, 29, '1/2 cup'),
(9, 36, '1/2 tsp'),
(9, 71, ''),
(9, 66, '3'),
(9, 72, '1 1/2 cups'),
(9, 40, '1/3 cup'),
(9, 73, ''),
(9, 74, ''),
(10, 45, '1 1/2 tbsp'),
(10, 75, '500 g'),
(10, 76, '1 cup'),
(10, 38, '1'),
(10, 77, '2'),
(10, 78, '1'),
(10, 79, '1 tsp'),
(10, 80, '1 tsp'),
(10, 21, '1/2 tsp'),
(10, 49, '1/4 tsp'),
(10, 27, '3/4 tsp'),
(10, 33, '1/2 tsp'),
(10, 34, '30g'),
(10, 81, '2'),
(10, 82, '3 tbsp'),
(10, 83, '2 cups'),
(10, 84, '1 tsp'),
(10, 10, '1/4 – 1/2 tsp'),
(10, 85, ''),
(10, 86, ''),
(11, 87, '2 tbsp'),
(11, 8, '1/2'),
(11, 7, '2'),
(11, 88, '120 g'),
(11, 89, '2 cups'),
(11, 90, '2 cups'),
(11, 91, '3'),
(11, 92, '3/4 cups'),
(11, 93, '1 tbsp'),
(11, 11, '1 tbsp'),
(11, 4, '1 tbsp'),
(11, 94, '1 tsp'),
(11, 95, '1/4 tsp'),
(12, 96, '45ml'),
(12, 97, '90ml'),
(12, 98, '15ml'),
(12, 99, ''),
(12, 100, ''),
(13, 101, '30ml'),
(13, 102, '30ml'),
(13, 103, '10'),
(13, 104, '60ml'),
(13, 105, '1/2 cup'),
(13, 106, ''),
(13, 107, ''),
(14, 108, '2 tbsp'),
(14, 93, '2 tbsp'),
(14, 109, '2 1/2 tsp'),
(14, 110, '1/2 tsp'),
(14, 95, '1/2 tsp'),
(14, 111, '100g'),
(14, 5, '2 tbsp'),
(14, 112, '8-10'),
(14, 91, '2'),
(14, 113, '1/2'),
(14, 7, '4'),
(14, 114, '1 tsp'),
(14, 115, '250g'),
(14, 116, '1 cup'),
(14, 117, '2 tsp'),
(15, 118, '3'),
(15, 119, '2 tbsp'),
(15, 4, '2 tsp'),
(15, 10, '2 tsp'),
(15, 11, '1 tbsp'),
(15, 120, '2 tbsp'),
(15, 121, '1 tsp'),
(15, 94, '2 tsp'),
(15, 122, '2 tbsp'),
(15, 91, '2'),
(15, 7, '3'),
(15, 123, '120g'),
(15, 124, '100g'),
(15, 125, '2 cups'),
(15, 126, '1 cup'),
(15, 92, '3'),
(16, 40, '1 1/2'),
(16, 127, '2 tsp'),
(16, 27, '3/4 tsp'),
(16, 66, '3'),
(16, 12, '1 cup'),
(16, 36, '2 cup'),
(16, 128, '1/2 cup'),
(16, 129, '1 x 340g'),
(16, 130, '1 x 395g'),
(16, 131, '1 cup'),
(16, 132, '1 tsp'),
(17, 133, '800g'),
(17, 134, '3/4 tsp'),
(17, 135, '1/2 tsp'),
(17, 45, '2 tbsp'),
(17, 34, '30g'),
(17, 136, '200g'),
(17, 56, '125g'),
(17, 8, '1'),
(17, 7, '2'),
(17, 137, '1'),
(17, 138, '1'),
(17, 139, '330ml'),
(17, 83, '2 cups'),
(17, 13, '1 cup'),
(17, 140, '3/4 tsp'),
(17, 82, '60g'),
(17, 141, '1'),
(17, 142, '1'),
(17, 143, '1'),
(17, 144, ''),
(18, 145, '500g'),
(18, 108, '1 tbsp'),
(18, 93, '1 tbsp'),
(18, 27, '1/2 tsp'),
(18, 3, '1 1/4 tsp'),
(18, 146, '2 tbsp'),
(18, 147, '2 tbsp'),
(18, 12, '1/2 tsp'),
(18, 148, '1/2 tsp'),
(18, 122, '4 tbsp'),
(18, 149, '1/2 cup'),
(18, 8, '1'),
(18, 150, '2 tbsp'),
(18, 151, '5'),
(18, 24, '1/2 cup'),
(18, 152, '1 tsp'),
(18, 153, ''),
(19, 136, '650g'),
(19, 154, '50g'),
(19, 7, '2 – 3'),
(19, 155, ''),
(19, 45, '1.5 tbsp'),
(19, 156, '1 1/2'),
(19, 157, '1 1/2'),
(19, 13, '1 1/4'),
(19, 49, '1 tsp'),
(19, 22, '1 tsp'),
(19, 158, '3'),
(20, 159, '1'),
(20, 28, '2 tbsp'),
(20, 160, '2 tsp'),
(20, 27, '1/8 tsp'),
(20, 161, '1 cup'),
(20, 162, '1/2 cup'),
(21, 163, '1.8kg'),
(21, 164, '1 cup'),
(21, 134, '1 tbsp'),
(21, 143, '1'),
(21, 82, '2 1/4 cups'),
(21, 146, '3/4 cup'),
(21, 165, '3/4 tsp'),
(21, 33, '1.5 tbsp'),
(21, 166, '1.5 tsp'),
(21, 25, '1/2 tsp'),
(21, 80, '1.5 tsp'),
(21, 22, '3 tsp'),
(21, 167, '1 tsp'),
(21, 168, '3/4 tsp'),
(21, 49, '1.5 tsp'),
(21, 23, '1.5 tsp'),
(22, 34, '225 g'),
(22, 66, '4'),
(22, 72, '125ml'),
(22, 36, '2 tsp'),
(22, 40, '265g'),
(22, 146, '1/4 cup'),
(22, 127, '2 tsp'),
(22, 35, '1 1/2 cups'),
(22, 134, '3/4 tsp'),
(22, 169, '625 ml'),
(22, 12, '2 tbsp'),
(22, 170, '400g'),
(23, 171, '280g'),
(23, 3, '1 tsp'),
(23, 172, '1 cup'),
(23, 26, '1/4 cup'),
(23, 34, '80g'),
(23, 91, '2'),
(23, 40, '1 1/4 cups'),
(23, 127, '1 1/2 tsp'),
(24, 171, '280g'),
(25, 173, '40ml'),
(25, 174, '20ml'),
(25, 175, '20ml'),
(25, 176, '3'),
(26, 177, '3 tsp'),
(26, 178, '1 tsp'),
(26, 24, '1 tsp'),
(26, 21, '1/2 tsp'),
(26, 179, '1/2 tsp'),
(26, 154, '40g'),
(26, 8, '1'),
(26, 7, '3'),
(26, 114, '2 tsp'),
(26, 180, '275g'),
(26, 181, '2'),
(26, 157, '560ml'),
(26, 182, '300g'),
(26, 134, '1 1/4'),
(26, 33, '1/2 tsp'),
(26, 183, '1 cup'),
(26, 184, ''),
(27, 185, '140g'),
(28, 186, '400g'),
(28, 187, '2'),
(28, 188, '1'),
(28, 189, '1'),
(28, 7, '5'),
(28, 190, '5'),
(28, 191, '3'),
(28, 28, '4 tbsp'),
(28, 27, '1 tsp'),
(28, 33, '1/4 tsp'),
(28, 192, '2 tbsp'),
(29, 193, '2 x 180g'),
(29, 194, '1 tsp'),
(29, 195, ''),
(29, 196, ''),
(29, 197, '1/2 cup'),
(29, 114, '2 tbsp'),
(29, 198, '1 tbsp'),
(29, 4, '2 tsp'),
(29, 94, '2 tsp'),
(29, 5, '2 tbsp'),
(30, 66, ''),
(31, 199, '3'),
(31, 200, '350g'),
(31, 134, '3/4 tsp'),
(31, 110, '2.5 tsp'),
(31, 4, '1 tsp'),
(31, 93, '1.5 tbsp'),
(31, 124, '150g'),
(31, 201, '2 tbsp'),
(31, 202, '20 – 25'),
(31, 203, '50g'),
(32, 204, '175g'),
(32, 122, '2 tsp'),
(32, 170, '500g'),
(32, 205, ''),
(32, 206, ''),
(32, 207, ''),
(34, 208, '265 g'),
(34, 209, '55 g'),
(34, 210, '1.5 tsp'),
(34, 3, '1.5 tsp'),
(34, 12, '440 g'),
(34, 134, '1 tsp'),
(34, 91, '2'),
(34, 72, '250 ml'),
(34, 122, '125 ml'),
(34, 36, '2 tsp'),
(34, 172, '250 ml');

-- --------------------------------------------------------

--
-- 表的结构 `star`
--

DROP TABLE IF EXISTS `star`;
CREATE TABLE IF NOT EXISTS `star` (
  `user_id` int NOT NULL,
  `recipe_id` int NOT NULL,
  `star_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`recipe_id`),
  KEY `recipe_id` (`recipe_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `star`
--

INSERT INTO `star` (`user_id`, `recipe_id`, `star_at`) VALUES
(7, 2, '2026-09-06 01:40:25'),
(7, 5, '2026-09-06 14:56:06'),
(7, 9, '2026-09-06 01:41:01'),
(7, 33, '2026-09-06 02:29:30'),
(7, 10, '2026-09-06 09:13:15'),
(7, 12, '2026-09-06 15:51:39'),
(7, 8, '2026-09-06 16:21:57'),
(7, 16, '2026-09-06 16:21:58');

-- --------------------------------------------------------

--
-- 表的结构 `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;

--
-- 转存表中的数据 `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `profile_image`) VALUES
(1, 'NonoWong', 'doublee.no@gmail.com', 'e67697dcb59f3904f2e18ceb2b6da4d7', NULL),
(2, 'Cayden', 'srcea.nono@gmail.com', '797851c83e2c99efc9e4722c1974a267', NULL),
(3, 'Rachael', 'doublee.no@1utar.my', 'c140e731f162528cedcd1689b05355ee', NULL),
(4, 'Boo', 'booboo151123@gmail.com', '00d8ae16f31f875365e5836e9158b88a', NULL),
(5, 'Sam', 'samyuxiang28@gmail.com', '71c27fd565cecd00b9c5bd762e4ed555', NULL),
(6, 'Xinhui', 'flytoera@gmail.com', '6d3a0c7b0702db11ae5d2433e2888fb5', NULL),
(7, '2500959', '2500959@1utar.my', '1103fb62d4197f8f246ee1b22461ab19', NULL),
(8, 'test', 'test@test.com', '05a671c66aefea124cc08b76ea6d30bb', NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

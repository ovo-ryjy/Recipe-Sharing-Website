-- =====================================
-- DATABASE INITIALISATION
-- =====================================
DROP DATABASE IF EXISTS recipe_db;
CREATE DATABASE recipe_db CHARACTER SET utf8 COLLATE utf8_general_ci;
USE recipe_db;

-- =====================================
-- CREATE TABLE 
-- =====================================

-- =====================================
-- 1. Users Table
-- =====================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    profile_image VARCHAR(255)
);

-- =====================================
-- 2. Recipes Table
-- =====================================
CREATE TABLE recipes (

    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_name VARCHAR(100) NOT NULL,

    category ENUM('Rice','Noodles','Meat','Vegetable','Dessert','Beverage'),
    cooking_method ENUM('Fry','Deep Fry','Steam','Boil','Bake','Blend'),
    
    step TEXT,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    user_id INT NOT NULL,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE   /*父资料(user)删除，子资料(recipe)一起删除*/
);

-- =====================================
-- 3. Recipe Images Table
-- =====================================
CREATE TABLE recipe_images (

    image_id INT AUTO_INCREMENT PRIMARY KEY,

    recipe_id INT NOT NULL,

    image_path VARCHAR(255) NOT NULL,

    FOREIGN KEY(recipe_id)
        REFERENCES recipes(recipe_id)
        ON DELETE CASCADE
);

-- =====================================
-- 4. Ingredients Table
-- =====================================
CREATE TABLE ingredients (

    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,

    ingredient_name VARCHAR(100)
        NOT NULL UNIQUE

);

-- =====================================
-- 5. Recipe Ingredients Table
-- =====================================
CREATE TABLE recipe_ingredients (

    recipe_id INT,

    ingredient_id INT,

    amount VARCHAR(50),

    PRIMARY KEY(recipe_id, ingredient_id),

    FOREIGN KEY(recipe_id)
        REFERENCES recipes(recipe_id)
        ON DELETE CASCADE,

    FOREIGN KEY(ingredient_id)
        REFERENCES ingredients(ingredient_id)
        ON DELETE CASCADE
);

-- =====================================
-- 6. Comments Table
-- =====================================
CREATE TABLE comments (

    comment_id INT AUTO_INCREMENT PRIMARY KEY,

    recipe_id INT NOT NULL,

    user_id INT NOT NULL,

    comment_text TEXT NOT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(recipe_id)
        REFERENCES recipes(recipe_id)
        ON DELETE CASCADE,

    FOREIGN KEY(user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);

-- =====================================
-- 7. Ratings Table
-- =====================================
CREATE TABLE ratings (

    user_id INT NOT NULL,

    recipe_id INT NOT NULL,

    rating INT NOT NULL,

    rated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (user_id, recipe_id),

    CHECK (rating BETWEEN 1 AND 5),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (recipe_id)
        REFERENCES recipes(recipe_id)
        ON DELETE CASCADE
);

-- =====================================
-- 8. Favorites Table
-- =====================================
CREATE TABLE likes (

    user_id INT,

    recipe_id INT,

    liked_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY(user_id, recipe_id),

    FOREIGN KEY(user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY(recipe_id)
        REFERENCES recipes(recipe_id)
        ON DELETE CASCADE
);

-- =====================================
-- INSERT DATA
-- =====================================

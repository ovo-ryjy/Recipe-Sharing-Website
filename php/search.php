<?php

session_start();

// Check login status
$is_logged_in = isset($_SESSION['user_id']);

if($is_logged_in){
    $user_id = $_SESSION['user_id'];
}else{
    $user_id = 0;
}

// Connect database
$conn = mysqli_connect(
    'localhost',
    'root',
    '',
    'recipe_db',
    3308
);

if(!$conn){
    die('Connection failed: ' . mysqli_connect_error());
}


// Get values from GET
$ingredient = $_GET['ingredient'] ?? '';
$category = $_GET['category'] ?? '';
$cookingMethod = $_GET['cookingMethod'] ?? '';


// Start SQL
$sql = "
    SELECT DISTINCT
        recipes.recipe_id,
        recipes.recipe_name,
        recipes.category,
        recipes.cooking_method,
        users.username,

        (
            SELECT recipe_images.image_path
            FROM recipe_images
            WHERE recipe_images.recipe_id = recipes.recipe_id
            ORDER BY recipe_images.image_id ASC
            LIMIT 1
        ) AS image_path,

        EXISTS (
            SELECT *
            FROM likes
            WHERE likes.user_id = '$user_id'
            AND likes.recipe_id = recipes.recipe_id
        ) AS user_liked,

        EXISTS (
            SELECT *
            FROM star
            WHERE star.user_id = '$user_id'
            AND star.recipe_id = recipes.recipe_id
        ) AS user_favorited

    FROM recipes

    JOIN users
        ON recipes.user_id = users.user_id

    LEFT JOIN recipe_ingredients
        ON recipes.recipe_id = recipe_ingredients.recipe_id

    LEFT JOIN ingredients
        ON recipe_ingredients.ingredient_id = ingredients.ingredient_id

    WHERE 1=1
";


// Search ingredient
if($ingredient != ''){

    $ingredient = mysqli_real_escape_string(
        $conn,
        $ingredient
    );

    $sql .= " AND (
        recipes.recipe_name LIKE '%$ingredient%'
        OR ingredients.ingredient_name LIKE '%$ingredient%'
    )";
}


// Search category
if($category != ''){

    $category = mysqli_real_escape_string(
        $conn,
        $category
    );

    $sql .= " AND recipes.category = '$category'";
}


// Search cooking method
if($cookingMethod != ''){

    $cookingMethod = mysqli_real_escape_string(
        $conn,
        $cookingMethod
    );

    $sql .= " AND recipes.cooking_method = '$cookingMethod'";
}


// Execute query
$result = mysqli_query($conn, $sql);

if(!$result){
    die(mysqli_error($conn));
}


if(mysqli_num_rows($result) == 0){

    echo '<p>No recipes found.</p>';

}else{

    while($row = mysqli_fetch_assoc($result)){

        // Check Like
        if($row['user_liked'] == 1){
            $likeIcon = "♥";
        }else{
            $likeIcon = "♡";
        }

        // Check Favorite
        if($row['user_favorited'] == 1){
            $favoriteIcon = "★";
        }else{
            $favoriteIcon = "☆";
        }

        $location = "../post/recipe.php?id=" . $row['recipe_id'];

        echo '<article class="recommand-post" onclick="window.location.href=\'' . $location . '\'">';

        echo '<img src="' . $row['image_path'] . '">';

        echo '<h3>' . $row['recipe_name'] . '</h3>';

        echo '<p>' . $row['username'] . '</p>';

        echo '<button 
                class="recommand-post-btn like-btn" 
                data-recipe-id="' . $row['recipe_id'] . '"
                data-logged-in="' . ($is_logged_in ? '1' : '0') . '">'
                . $likeIcon .
              '</button>';

        echo '<button 
                class="recommand-post-btn favorite-btn" 
                data-recipe-id="' . $row['recipe_id'] . '"
                data-logged-in="' . ($is_logged_in ? '1' : '0') . '">'
                . $favoriteIcon .
              '</button>';

        echo '</article>';
    }
}


mysqli_free_result($result);
mysqli_close($conn);

?>
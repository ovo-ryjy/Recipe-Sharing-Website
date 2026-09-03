<?php

//Process account creation only when the form is submitted. 

// Connect to the recipe_db database server. 
$conn = mysqli_connect('localhost','root','','recipe_db',3308); 

//Stop execution if the database connection fails. 
if (!$conn){ 
    die('Connection failed: '.mysqli_connect_error()); 
}

// Get values from GET
$ingredient = $_GET['ingredient'] ?? '';
$category = $_GET['category'] ?? '';
$cookingMethod = $_GET['cookingMethod'] ?? '';

// Start SQL
/*
WHERE 1=1 不是在真的筛选东西。

因为：1=1 永远是 TRUE。

所以：SELECT * FROM recipes WHERE 1=1
基本等于：SELECT * FROM recipes

它的主要用途是方便我们后面不断添加：
$sql .= " AND category = '$category'";
*/
$sql = "
    SELECT DISTINCT recipes.*
    FROM recipes

    LEFT JOIN recipe_ingredients
        ON recipes.recipe_id = recipe_ingredients.recipe_id

    LEFT JOIN ingredients
        ON recipe_ingredients.ingredient_id = ingredients.ingredient_id

    WHERE 1=1
";

// Search ingredient
if ($ingredient != '') {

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
if ($category != '') {
    
    $category = mysqli_real_escape_string(
        $conn,
        $category
    );

    $sql .= " AND recipes.category = '$category'";
}

// Search cooking method
if ($cookingMethod != '') {
    
    $cookingMethod = mysqli_real_escape_string(
        $conn,
        $cookingMethod
    );

    $sql .= " AND recipes.cooking_method = '$cookingMethod'";
}

// Execute query
$search = mysqli_query($conn, $sql);

if (!$search) {
    die("Query failed: " . mysqli_error($conn));
}

?>

<!DOCTYPE html>

<html>

<head>
    <title>Search Results</title>
</head>

<body>

<h1>Search Results</h1>

<?php

if (mysqli_num_rows($search) > 0) {

    while ($row = mysqli_fetch_assoc($search)) {

        echo "<h2>" . htmlspecialchars($row['recipe_name']) . "</h2>";

        echo "<p>Category: "
            . htmlspecialchars($row['category'])
            . "</p>";

        echo "<p>Cooking Method: "
            . htmlspecialchars($row['cooking_method'])
            . "</p>";

        echo "<hr>";
    }

} else {

    echo "<p>No recipes found.</p>";

}

// Free result set and close connection
mysqli_free_result ($search);
mysqli_close ($conn);

?>

</body>

</html>

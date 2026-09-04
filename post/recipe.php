<?php
	$id = $_GET['id'];
	
	$dbHost = 'localhost';
	$dbUser = 'root';
	$dbPass = '';
	$dbName = 'recipe_db';
	$port = 3308;
	$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
	
	if(!$conn){
		die('Could not connect to database: ' . mysqli_connect_error());
	}else{
		
		//get recipe info
		$sql = "SELECT recipes.recipe_name,recipes.step,recipes.created_at,recipes.updated_at,
				users.username,
				recipe_images.image_path
				FROM recipes 
				JOIN users
					ON recipes.user_id = users.user_id
				JOIN recipe_images
					ON recipes.recipe_id = recipe_images.recipe_id
				WHERE recipesrecipe_id = '$id'";
		
		$result = mysqli_query($conn, $sql);
		$recipe = mysqli_fetch_assoc($result);
		
		//get recipe's ingredients info
		$sql = "SELECT ingredients.ingredient_name, recipe_ingredients.amount 
						FROM recipe_ingredients 
						JOIN ingredients
							ON recipe_ingredients.ingredient_id = ingrediants.ingredient_id
						WHERE recipe_id = '$id'";
		
		$result = mysqli_query($conn, $sql);
		
		$ingredients = [];
		while($row = mysqli_fetch_assoc($result)){
			$ingredients[] = $row;
		}
		
		mysqli_close($conn);
	}
	
?>

<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<link rel = "stylesheet" href = "../css/style.css">
	<title><?php echo $recipe['recipe_name'] . ' posted by ' . $recipe['username'];?></title> 
</head>
<body>
	<?php include('../includes/header.php');?>
	
	<h1><?php $recipe['recipe_name'];?></h1>
	<p>posted by <?php echo $recipe['username'];?></p>
	<?php
		if(recipe['updated_at'] === null){
			echo "<p id = 'time'>created at <?php echo recipe['created_at'];?></p>";
		}else{
			echo "<p id = 'time'>updated at <?php echo recipe['updated_at'];?></p>";
		}
	?>
		
	<image src = "<?php echo $recipe['image_path'];?>">
	<p>
		========== Ingredients ==========<br>
		<?php forEach($ingredients as $ingredient){
			echo $ingredient['ingredient_name'] . "\t" . $ingredient['amount'] . "<br>";
		}?>
		=================================<br>
	</p>
	<p>
		Step:
		<?php echo recipe['step'];?>
	</p>
	<div id = "comment-container">
		<?php include('comment.php');?>
	</div>
	
</body>
</html>
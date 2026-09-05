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
				users.username
				FROM recipes 
				JOIN users
					ON recipes.user_id = users.user_id
				WHERE recipes.recipe_id = '$id'";
		
		$result = mysqli_query($conn, $sql);
		$recipe = mysqli_fetch_assoc($result);
		
		//get recipe's ingredients info
		$sql = "SELECT ingredients.ingredient_name, recipe_ingredients.amount 
						FROM recipe_ingredients 
						JOIN ingredients
							ON recipe_ingredients.ingredient_id = ingredients.ingredient_id
						WHERE recipe_ingredients.recipe_id = '$id'";
		
		$result = mysqli_query($conn, $sql);
		
		$ingredients = [];
		while($row = mysqli_fetch_assoc($result)){
			$ingredients[] = $row;
		}
		
		$sql = "SELECT *
					FROM recipe_images
					WHERE recipe_images.recipe_id = '$id'";
		
		$result = mysqli_query($conn, $sql);
		
		$images = [];
		while($row = mysqli_fetch_assoc($result)){
			$images[] = $row;
		}
		
		mysqli_close($conn);
	}
	
?>

<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<link rel = "stylesheet" href = "../css/recipe.css">
	<title><?php echo $recipe['recipe_name'] . ' posted by ' . $recipe['username'];?></title> 
</head>
<body>
	<?php include('../includes/header.php');?>
	
	<div class = "recipe-container">
		<h1 id = "recipe-title"><?php echo $recipe['recipe_name'];?></h1>
		<p id = "recipe-info">
			Posted by 
			<?php 
				echo $recipe['username'];

				if($recipe['updated_at'] === null){
					echo "<span class = 'time'> created at " . $recipe['created_at'];
				}else{
					echo "<span class = 'time'> updated at " . $recipe['updated_at'];
				}
			?>
		</p>
		
		<br>
		
		<?php 
			forEach($images as $image){
				echo "<img src = '" . $image["image_path"] . "'>";
			}
		?>
		<br><br>	
		Ingredients: <br>
		<ul>
			<?php forEach($ingredients as $ingredient){
				echo "<li>" . $ingredient['ingredient_name'] . "  ---  " . $ingredient['amount'] . "</li>";
			}?>
		</ul>
		
		<p>
			Step:<br><br>
			<?php echo nl2br($recipe['step']);?>
		</p>
		
		<?php include('comment.php');?>
	</div>
</body>
</html>
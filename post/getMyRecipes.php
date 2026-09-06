<?php
	session_start();
	
	if(isset($_SESSION['user_id'])){
		$user_id = $_SESSION['user_id'];
	}else{
		echo "Please login first.";
		exit();
	}
	
	$dbHost = 'localhost';
	$dbUser = 'root';
	$dbPass = '';
	$dbName = 'recipe_db';
	$port = 3308;
	
	$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
	
	if(!$conn){
		die('Could not connect to database: ' . mysqli_connect_error());
	}
	
	// Get only recipes posted by current user
	$sql = "SELECT 
				recipes.recipe_id,
				recipes.recipe_name,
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
			
			WHERE recipes.user_id = '$user_id'
			
			ORDER BY recipes.updated_at DESC";
	
	$result = mysqli_query($conn, $sql);
	
	if(!$result){
		die(mysqli_error($conn));
	}
	
	if(mysqli_num_rows($result) == 0){
		
		echo '<p>You have not posted any recipes yet.</p>';
		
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
			
			echo '<button class="recommand-post-btn like-btn" data-recipe-id="' . $row['recipe_id'] . '">' . $likeIcon . '</button>';
			
			echo '<button class="recommand-post-btn favorite-btn" data-recipe-id="' . $row['recipe_id'] . '">' . $favoriteIcon . '</button>';
			
			echo '</article>';
		}
	}
	
	mysqli_close($conn);
?>

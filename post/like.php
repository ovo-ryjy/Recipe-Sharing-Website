<?php
	session_start();
	
	// Get recipe ID
	$recipe_id = $_GET["recipe_id"];
	
	// Check whether user is logged in
	if(isset($_SESSION['user_id'])){
		$user_id = $_SESSION['user_id'];
	}else{
		$user_id = "";
	}
	
	// Stop if user is not logged in
	if($user_id == ""){
		echo "error";
		exit();
	}
	
	// Database connection
	$dbHost = 'localhost';
	$dbUser = 'root';
	$dbPass = '';
	$dbName = 'recipe_db';
	$port = 3308;
	
	$conn = mysqli_connect(
		$dbHost,
		$dbUser,
		$dbPass,
		$dbName,
		$port
	);
			
	if(!$conn){
		die('Could not connect to database: ' . mysqli_connect_error());
	}
	
	// Check whether this user already liked this recipe
	$sql = "SELECT * 
			FROM likes 
			WHERE user_id = '$user_id' 
			AND recipe_id = '$recipe_id'";
	
	$result = mysqli_query($conn, $sql);
	
	if(mysqli_num_rows($result) > 0){
		
		// User already liked it
		// Remove the Like record
		$sql = "DELETE FROM likes 
				WHERE user_id = '$user_id' 
				AND recipe_id = '$recipe_id'";
		
		if(mysqli_query($conn, $sql)){
			echo "unliked";
		}else{
			echo "error";
		}
		
	}else{
		
		// User has not liked it
		// Add a new Like record
		$sql = "INSERT INTO likes(recipe_id, user_id, liked_at) 
				VALUES('$recipe_id', '$user_id', NOW())";
		
		if(mysqli_query($conn, $sql)){
			echo "liked";
		}else{
			echo "error";
		}
	}
	
	mysqli_close($conn);
?>
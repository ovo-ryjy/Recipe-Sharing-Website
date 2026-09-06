<?php
	session_start();
	
	$recipe_id = $_GET["recipe_id"];
	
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
	
	$dbHost = 'localhost';
	$dbUser = 'root';
	$dbPass = '';
	$dbName = 'recipe_db';
	$port = 3308;
	$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
			
	if(!$conn){
		die('Could not connect to database: ' . mysqli_connect_error());
	}else{
		$sql = "SELECT * FROM star WHERE user_id = '$user_id' AND recipe_id = '$recipe_id'";
		if(mysqli_num_rows(mysqli_query($conn, $sql)) > 0){
			$sql = "DELETE FROM star WHERE user_id = '$user_id' AND recipe_id = '$recipe_id'";
			if(mysqli_query($conn, $sql)){
				echo "unstared";
			}else{
				echo "error";
			}
		}else{
			$sql = "INSERT INTO star(recipe_id, user_id) VALUES('$recipe_id', '$user_id')";
			if(mysqli_query($conn, $sql)){
				echo "stared";
			}else{
				echo "error";
			}
		}
	}
	
	mysqli_close($conn);
?>
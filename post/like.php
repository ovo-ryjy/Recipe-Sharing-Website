<?php
	session_start();
	
	$recipe_id = $_GET["recipe_id"];
	
	if(isset($_SESSION['user_id'])){
		$user_id = $_SESSION['user_id'];
	}else{
		$user_id = "";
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
		$sql = "SELECT * FROM likes WHERE user_id = '$user_id' AND recipe_id = '$recipe_id'";
		if(mysqli_num_rows(mysqli_query($conn, $sql)) > 0){
			$sql = "DELETE FROM likes WHERE user_id = '$user_id' AND recipe_id = '$recipe_id'";
			if(mysqli_query($conn, $sql)){
				echo "unliked";
			}else{
				echo "error";
			}
		}else{
			$sql = "INSERT INTO likes(recipe_id, user_id) VALUES('$recipe_id', '$user_id')";
			if(mysqli_query($conn, $sql)){
				echo "liked";
			}else{
				echo "error";
			}
		}
	}
	
	mysqli_close($conn);
?>
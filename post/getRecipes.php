<?php
	$dbHost = 'localhost';
	$dbUser = 'root';
	$dbPass = '';
	$dbName = 'recipe_db';
	$port = 3308;
	$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
			
	if(!$conn){
		die('Could not connect to database: ' . mysqli_connect_error());
	}else{
		$sql = "SELECT * FROM "
	}
?>
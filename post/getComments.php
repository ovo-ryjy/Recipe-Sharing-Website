<?php
	$id = $_GET['id'];
	$order = $_GET['displayOrder'];
	
	$dbHost = 'localhost';
	$dbUser = 'root';
	$dbPass = '';
	$dbName = 'recipe_db';
	$port = 3308;
	$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
	
	if(!$conn){
		die('Could not connect to database: ' . mysqli_connect_error());
	}else{
		
		if($order === "newest"){
			$sql = "SELECT users.username, users.profile_image,
					comments.created_at, comments.comment_text
					FROM comments
					JOIN users
						ON comments.user_id = users.user_id
					WHERE comments.recipe_id = '$id'
					ORDER BY comments.created_at DESC";
		}else{
			$sql = "SELECT users.username, users.profile_image,
					comments.created_at, comments.comment_text
					FROM comments
					JOIN users
						ON comments.user_id = users.user_id
					WHERE comments.recipe_id = '$id'
					ORDER BY comments.created_at ASC";
		}
		
		$result = mysqli_query($conn, $sql);
		
		while($row = mysqli_fetch_assoc($result)){
			echo '<article class = "recommand-post">';
			echo '<img src ="' . $row['profile_image'] . '">';
			echo '<h3>' . $row['username'] . '</h3>';
			echo '<p>Comment at ' . $row['created_at'] . '</p>';
			echo '<p>' . $row['comment_text'] . '</p>';
			echo '</article>';
		}
		
		mysqli_close($conn);
	}
	
?>

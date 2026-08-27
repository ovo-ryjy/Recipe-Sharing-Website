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
		
		//get comments
		$sql = "SELECT users.username, users.profile_image,
				comments.created_at, comments.comment_text
				FROM comments
				JOIN users
					ON comments.user_id = users.user_id
				WHERE recipe_id = '$id'";
		
		$result = mysqli_query($conn, $sql);
		
		$comments = [];
		while($row = mysqli_fetch_assoc($result)){
			$comments[] = $row;
		}
		
		mysqli_close($conn);
	}
	
?>

<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<link rel = "stylesheet" href = "../css/style.css">
</head>
<body>
	<div class = "container" id = "comment-container">
		<form id = "comment-form">
			<textarea id = "comment-field" placeholder = "Comment... "></textarea>
			<input type = "submit" value = "Send">
		</form>
		
	</div>
	
</body>
</html>
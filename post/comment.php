<?php
	if($_SERVER['REQUEST_METHOD'] == 'POST'){
		$comment_text = $_POST['comment_text'];
		$user_id = $_SESSION['user_id'];
		$id = $_GET['id'];
		if(trim($comment_text) !== ""){
			
			// Stop if user is not logged in
			if($user_id == ""){
				echo "<script>
							alert('You have to login account to use this function. ');
							window.location.href = '../php/login.php';
						</script>";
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
				$sql = "INSERT INTO comments (recipe_id, user_id, comment_text) VALUES ('$id', '$user_id', '$comment_text')";
				$result = mysqli_query($conn, $sql);
			}
			
			mysqli_close($conn);
		}
	}
?>

<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
</head>
<body>
	<div class = "container" id = "comment-container"> <!-- Comment Section --->
	
		<form id = "comment-form" method = "post"> <!--User Input Comment--->
			<textarea id = "comment-text" name = "comment_text" placeholder = "Comment... " oninput = "checkComment()"></textarea>
			<input type = "submit" id = "send-comment-btn" value = "Send" disabled>
		</form>
		
		<select id = "display-order" name = "displayOrder" onchange = "loadComments()"> <!--Selection for Comments Display Order--->
			<option value = "newest">Newest</option>
			<option value = "oldest">Oldest</option>
		</select>
		
		<div class = "container" id = "comments"></div> <!-- Display Comments --->
		
	</div>
	
	<script>var recipeId = <?php echo $id; ?>;</script>
	<script src = "../js/comment.js"></script>
	
</body>
</html>
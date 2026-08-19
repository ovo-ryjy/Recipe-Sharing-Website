<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<title>Register</title>
	<link rel = "stylesheet" href = "../css/style.css">
</head>
<body>

	<?php include('../includes/header.php');?>
	
	<?php
	if($_SERVER['REQUEST_METHOD'] != 'POST'){
	?>
	
	<form id = "register-form" class = "form-container" method = "post" novalidate>
		<h2>Register</h2>
		<label>Username: </label>
		<input type = "text" name = "username" required>
		<div id = "username-error" class = "error"></div>
		<label>Email: </label>
		<input type = "text" name = "email" required>
		<div id = "email-error" class = "error"></div>
		<label>Password: <label>
		<input type = "password" name = "password" required>
		<div id = "password-error" class = "error"></div>
		<label>Confirm Password: <label>
		<input type = "password" name = "confirm-password" required>
		<div id = "confirm-password-error" class = "error"></div>
		<button type = "submit">Register</button>
	</form>
	
	<?php
	}else{
		$username = $_POST['username'];
		$email = $_POST['email'];
		$password = $_POST['password'];
		$confirm_password = $_POST['confirm-password'];
		
		if($username !== '' && $email !== '' && $password !== '' && $confirm_password !== '' && $password === $confirm_password){
			$dbHost = 'localhost';
			$dbUser = 'root';
			$dbPass = '';
			$dbName = 'recipe_db';
			$port = 3308;
			$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
			
			if(!$conn){
				die('Cloud not connect to database: ' . mysqli_connect_error());
			}else{
				$sql = "INSERT INTO users(username, email, password) VALUES ('$username','$email','$password');";
				
				if(mysqli_query($conn, $sql)){
					mysqli_close($conn);
					echo "<script>
						alert('Success Registration. ');
						window.location.href = '../login/index.php';
						</script>";
					exit();
					
				}else{
					echo "<script>alert('Fail to register. Please try again. ');</script>";
					mysqli_close($conn);
				}
			}
		}
	}
	?>

	<script src = "../js/register.js"></script>
</body>
</html>
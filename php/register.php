<?php
	$username_error = '';
	$email_error = '';
	
	if($_SERVER['REQUEST_METHOD'] == 'POST'){
		$username = $_POST['username'];
		$email = $_POST['email'];
		$password = $_POST['password'];
		$confirm_password = $_POST['confirm-password'];
		
		$username_error = '';
		$email_error = '';
		
		if($username !== '' && preg_match('/^[a-zA-Z0-9_]+$/', $username) && 
			$email !== '' && filter_var($email, FILTER_VALIDATE_EMAIL) && 
			$password !== '' && strlen($password) >= 8 && 
			$confirm_password !== '' && $password === $confirm_password
		){
			$dbHost = 'localhost';
			$dbUser = 'root';
			$dbPass = '';
			$dbName = 'recipe_db';
			$port = 3308;
			$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
			
			if(!$conn){
				die('Cloud not connect to database: ' . mysqli_connect_error());
			}else{
				$checkUsername = "SELECT * FROM users WHERE username = '$username';";
				$checkEmail = "SELECT * FROM users WHERE email = '$email';";
				
				if(mysqli_num_rows(mysqli_query($conn, $checkUsername)) <= 0 && mysqli_num_rows(mysqli_query($conn, $checkEmail)) <= 0){
					$hashed_password = md5($password);
					
					$sql = "INSERT INTO users(username, email, password) VALUES ('$username','$email','$hashed_password');";
					
					if(mysqli_query($conn, $sql)){
						mysqli_close($conn);
						echo "<script>
							alert('Success Registration. ');
							window.location.href = 'index.php';
							</script>";
						exit();
						
					}else{
						echo "<script>alert('Fail to register. Please try again. ');</script>";
					}
				}else{
					if(mysqli_num_rows(mysqli_query($conn, $checkUsername)) > 0){
						$username_error = "Username already exist.";
					}
					if(mysqli_num_rows(mysqli_query($conn, $checkEmail)) > 0){
						$email_error = 'Email already exist. ';
					}
				}
				mysqli_close($conn);
			}
		}
	}
?>

<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<title data-i18n="register">Register</title>
	<link rel = "stylesheet" href = "../css/login.css">
</head>
<body>

	<?php include('../includes/header.php');?>
	
	<form id = "register-form" class = "form-container" method = "post" novalidate>
		
		<h2 data-i18n="register">Register</h2>

		<label data-i18n="username">Username: </label>

		<input type = "text" name = "username" required>

		<div id = "username-error" class = "error"><?php echo $username_error; ?></div>
		
		<label data-i18n="email">Email: </label>
		
		<input type = "text" name = "email" required>
		
		<div id = "email-error" class = "error"><?php echo $email_error; ?></div>
		
		<label data-i18n="password">Password: </label>
		
		<input type = "password" name = "password" required>
		
		<div id = "password-error" class = "error"></div>
		
		<label data-i18n="confirm_password">Confirm Password: </label>
		
		<input type = "password" name = "confirm-password" required>
		
		<div id = "confirm-password-error" class = "error"></div>
		
		<button type = "submit"
			data-i18n="register">Register</button><br><br>
		
		<a href = "../php/login.php"
			data-i18n="already_account">Already have Account? Click here to Login. </a>
	</form>
	
	

	<script src = "../js/register.js"></script>
</body>
</html>
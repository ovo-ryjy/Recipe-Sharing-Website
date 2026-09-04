<?php
	session_start();
	
	$login_error = '';
	$email = '';
	$username = '';
	
	if($_SERVER['REQUEST_METHOD'] == 'POST'){
		$username_email = $_POST['username-email'];
		if(filter_var($username_email, FILTER_VALIDATE_EMAIL)){
			$email = $username_email;
		}else if(preg_match('/^[a-zA-Z0-9_]+$/', $username_email)){
			$username = $username_email;
		}
		$password = $_POST['password'];
		
		if(($username !== '' || $email !== '') && 
		$password !== '' && strlen($password) >= 8){
			$dbHost = 'localhost';
			$dbUser = 'root';
			$dbPass = '';
			$dbName = 'recipe_db';
			$port = 3308;
			$conn = mysqli_connect($dbHost, $dbUser, $dbPass, $dbName, $port);
			
			if(!$conn){
				die('Could not connect to database: ' . mysqli_connect_error());
			}else{
				if($email !== ''){
					$query = "SELECT * FROM users WHERE email = '$email' AND password = '". md5($password) . "'";
				}else{
					$query = "SELECT * FROM users WHERE username = '$username' AND password = '". md5($password) . "'";
				}
				
				$result = mysqli_query($conn, $query);
				
				if(mysqli_num_rows($result) === 1){
					$row = mysqli_fetch_assoc($result);
					$_SESSION['username'] = $row['username'];
					$_SESSION['email'] = $row['email'];
					$_SESSION['user_id'] = $row['user_id'];
					
					echo "<script>
							alert('Login Successfully. ');
							window.location.href = '../home/index.php';
							</script>";
					exit();
				}else{
					$login_error = 'Invalid username/email or password';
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
	<title>Login</title>
	<link rel = "stylesheet" href = "../css/style.css">
</head>
<body>

	<?php include('../includes/header.php');?>
	
	<form id = "login-form" class = "form-container" method = "post" novalidate>
		<h2>Login</h2>
		<label>Username / Email: </label>
		<input type = "text" name = "username-email" required>
		<div id = "username-email-error" class = "error"></div>
		<label>Password: </label>
		<input type = "password" name = "password" required>
		<div id = "password-error" class = "error"></div>
		<div id = "login-error" class = "error"><?php echo $login_error; ?></div>
		<button type = "submit">Login</button><br><br>
		<a href = "../register/index.php">No Account? Click here to register. </a>
	</form>

	<script src = "../js/login.js"></script>
</body>
</html>
<html lang = "en">
<head>
	<meta charset = "UFT-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<title>Login</title>
	<link rel = "stylesheet" href = "../css/style.css">
	<script></script>
</head>
<body>

	<?php include('../includes/header.php');?>
	
	<form id = "login-form" class = "form-container">
	<h2>Login</h2>
	<label>Username / Email: </label>
	<input type = "text" name = "username-email" required>
	<div id = "username-email-error" class = "error"></div>
	<label>Password: </label>
	<input type = "password" name = "password" required>
	<div id = "password-error" class = "error"></div>
	<button>Login</button><br><br>
	<a href = "../register/">No Account? Click here to register</a>
	</form>
	

	<script src = "../js/javascript.js"></script>
</body>
</html>
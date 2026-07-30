<html>
<head>
	<title>Register</title>
	<link rel="stylesheet" href="../css/style.css">
</head>
<body>

	<?php include('../includes/header.php');?>
	
	<script src="../js/script.js"></script>
	
	<form id = "register-form" class = "form-container">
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
		<label>Comfirm Password: <label>
		<input type = "password" name = "comfirm-password" required>
		<div id = "comfirm-password-error" class = "error"></div>
		<button onclick = "validateRegister()">Register</button>
	</form>


	<script src="../js/javascript.js"></script>
</body>
</html>
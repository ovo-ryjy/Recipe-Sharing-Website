<html>
<head>
	<title>Login</title>
	<link rel="stylesheet" href="../css/style.css">
	<script></script>
</head>
<body>

	<?php include('../includes/header.php');?>

	
	<form class = "form-container">
	<h2>Login</h2>
	<label>Username / Email: </label>
	<input type = "text" ><br>
	<label>Password: </label>
	<input type = "password" name = "password"><br>
	<p id = "login_error" class = "error"></p><br>
	<button>Login</button><br><br>
	<a href = "../register/">No Account? Click here to register</a>
	</form>
	

	<script src="../js/javascript.js"></script>
</body>
</html>
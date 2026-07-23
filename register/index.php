<html>
<head>
	<title>Register</title>
	<link rel="stylesheet" href="../css/style.css">
</head>
<body>

	<?php include('../includes/header.php');?>
	
	<script src="../js/script.js"></script>
	
	<form class = "form-container">
		<h2>Register</h2>
		<label>Username: </label>
		<input type = "text" name = "username">
		<label>Email: </label>
		<input type = "text" name = "email">
		<label>Password: <label>
		<input type = "password" name = "password">
		<label>Comfirm Password: <label>
		<input type = "password" name = "comfirm_password">
		<p class = "error-msg">*hi</p>
		<button>Register</button><br>
	</form>



</body>
</html>
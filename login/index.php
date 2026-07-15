<html>
<head>
	<title>Login</title>
	<link rel="stylesheet" href="../styles/style.css">
	<script></script>
</head>
<body>

	<?php include('../includes/header.php');?>

<div class = "box">
	<h2>Login</h2>
	<form>
	Username / Email: <input type = "text"><br>
	Password: <input type = "password" name = "password"><br>
	<p id = "login_error" class = "error"></p><br>
	<button>Login</button><br><br>
	</form>
	<a href = "../register/">No Account? Click here to register</a>
</div>

</body>
</html>
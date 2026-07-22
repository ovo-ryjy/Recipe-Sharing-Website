<html>
<head>
	<title>Register</title>
	<link rel="stylesheet" href="../styles/style.css">
	<script>
		function register{
			if(username == null){
				document.getElementById("register_error").textContent = "*The username should not be empty. ";
			}else if(comfirm_password == ""){
				document.getElementById("register_error").textContent = "*please enter the password again for comfirm.";
			}else if(password != comfirm_password){
				document.getElementById("register_error").textContent = "*The comfirm password is not same with the password. ";
			}
		}
	</script>
</head>
<body>

	<?php include('../includes/header.php');?>

<div class = "box">

	<h2>Register</h2>
	<form>
		Username: <input type = "text" name = "username"><br>
		Email: <input type = "text" name = "email"><br>
		Password: <input type = "password" name = "password"><br>
		Comfirm Password: <input type = "password" name = "comfirm_password"><br>
		<p id = "register_error" class = "error">*hi</p><br>
		<button onclick = "register()">Register</button><br>
	</form>

</div>

</body>
</html>
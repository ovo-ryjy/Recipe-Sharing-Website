<html>
<head>
	<title>Register</title>
	<link rel="stylesheet" href="../styles/style.css">
	<script>
		function register{
			if(username == ""){
				
			}else if(comfirm_password == ""){
				document.getElementById("").innerHTML = "";
			}else if(password != comfirm_password){
				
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
		<p id = "register_error" class = "error"></p><br>
		<button onclick = "register()">Register</button><br>
	</form>

</div>

</body>
</html>
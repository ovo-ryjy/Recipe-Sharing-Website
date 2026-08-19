/*validateLogin可能要加的东西: 
- username/email 栏如何同时接收2种不同的variable
- 密码是否对应正确的帐号*/
function validateLogin(){
	isValid = true;
	var form = document.getElementById("login-form");
	
	document.querySelectorAll("#login-form div").forEach(function(div){
		div.textContent = "";
	});
	
	let emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
	if(form["username-email"].value.trim() === ""){
		document.getElementById("username-email-error").textContent = "Please enter your username / email";
		isValid = false;
	}else{
		
	}
	
	if(form["password"].value.trim() === ""){
		document.getElementById("password-error").textContent = "Please enter the password";
		isValid = false;
	}
}
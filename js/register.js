/*================================================================================================================
This javascript is use for register page, 
to validate user inputs(username, email, password, comfirm password),
and display error messages if have any invalid input.
(not including checking is the database have stored data that include any same inputs (username, email, password), 
this has been implemented on php in register/index.php)
================================================================================================================*/

let register_form = document.getElementById("register-form");

if(register_form){
	register_form.addEventListener("submit", function(event){
		
		event.preventDefault();	
		
		let form = register_form;
		let isValid = true;
		
		document.querySelectorAll("#register-form div").forEach(function(div){
			div.textContent = "";
		});
		
		let usernamePattern = /^[a-zA-Z0-9_]+$/;
		if(form["username"].value.trim() === ""){
			document.getElementById("username-error").textContent = "Please enter your username. ";
			isValid = false;
		}else if(!usernamePattern.test(form["username"].value)){
			document.getElementById("username-error").textContent = "Username should only contain letters, numbers and underscore. ";
			isValid = false;
		}
		
		let emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
		if(form["email"].value.trim() === ""){
			document.getElementById("email-error").textContent = "Please enter your email";
			isValid = false;
		}else if(!emailPattern.test(form["email"].value)){
			document.getElementById("email-error").textContent = "Please enter valid email";
			isValid = false;
		}
		
		if(form["password"].value.trim() === ""){
			document.getElementById("password-error").textContent = "Please enter the password";
			isValid = false;
		}else if(form["password"].value.length < 8){
			document.getElementById("password-error").textContent = "The password should have at least 8 charaters";
			isValid = false;
		}
		
		if(form["confirm-password"].value.trim() === ""){
			document.getElementById("confirm-password-error").textContent = "Please enter password again to confirm";
			isValid = false;
		}else if(form["confirm-password"].value !== form["password"].value){
			document.getElementById("confirm-password-error").textContent = "The confirm password must same with the password.";
			isValid = false;
		}
		
		if(isValid == true){
			form.submit();
		}
	});
}
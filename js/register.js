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
		
		const language = localStorage.getItem("language") || "en";
		
		let usernamePattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
		if(form["username"].value.trim() === ""){
			document.getElementById("username-error").textContent = translations[language].username_error;
			isValid = false;
		}else if(!usernamePattern.test(form["username"].value)){
			document.getElementById("username-error").textContent = translations[language].username_format_error;
			isValid = false;
		}
		
		let emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
		if(form["email"].value.trim() === ""){
			document.getElementById("email-error").textContent = translations[language].email_error;
		}else if(!emailPattern.test(form["email"].value)){
			document.getElementById("email-error").textContent = translations[language].email_invalid_error;
			isValid = false;
		}
		
		if(form["password"].value.trim() === ""){
			document.getElementById("password-error").textContent = translations[language].password_error;
			isValid = false;
		}else if(form["password"].value.length < 8){
			document.getElementById("password-error").textContent = translations[language].password_length_error;
			isValid = false;
		}
		
		if(form["confirm-password"].value.trim() === ""){
			document.getElementById("confirm-password-error").textContent = translations[language].confirm_password_error;
			isValid = false;
		}else if(form["confirm-password"].value !== form["password"].value){
			document.getElementById("confirm-password-error").textContent = translations[language].confirm_password_match_error;
			isValid = false;
		}
		
		if(isValid == true){
			form.submit();
		}
	});
}
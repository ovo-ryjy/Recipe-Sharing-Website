/*=====================================================================================
This javascript is use for login page, 
to validate user inputs (username, email, password),
and display error messages if have any invalid input.
(not including checking is the database have stored data that exactly macth to inputs, 
this has been implemented on php in login/index.php)
=====================================================================================*/

let login_form = document.getElementById("login-form");

if(login_form){
	login_form.addEventListener("submit", function(event){
		
		//avoid for website reload
		event.preventDefault();	
		
		let form = login_form;
		let isValid = true;
		
		//get selected language
        const language = localStorage.getItem("language") || "en";

		//clear the error messages
		document.querySelectorAll("#login-form div").forEach(function(div){
			div.textContent = "";
		});
		
		let usernamePattern = /^[a-zA-Z0-9_]+$/;
		let emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
		
		//check it is emtpy or not
		if(form["username-email"].value.trim() === ""){ 
			document.getElementById("username-email-error").textContent = translations[language].username_email_error;
			isValid = false;
		//check email format is valid or not
		//check username has include invalid symbols or not
		}else if(!usernamePattern.test(form["username-email"].value) && 
		!emailPattern.test(form["username-email"].value)){  
			document.getElementById("username-email-error").textContent = translations[language].username_email_invalid_error;
			isValid = false;
		}
		
		//check it is emtpy or not
		if(form["password"].value.trim() === ""){ 
			document.getElementById("password-error").textContent = translations[language].password_error;
			isValid = false;
		}else if(form["password"].value.length < 8){
			document.getElementById("password-error").textContent = translations[language].password_length_error;
			isValid = false;
		}
		
		if(isValid === true){
			form.submit();
		}
	});
}
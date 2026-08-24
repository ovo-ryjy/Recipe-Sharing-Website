let login_form = document.getElementById("login-form");

if(login_form){
	login_form.addEventListener("submit", function(event){
		
		event.preventDefault();	
		
		let form = login_form;
		let isValid = true;
		
		document.querySelectorAll("#login-form div").forEach(function(div){
			div.textContent = "";
		});
		
		let usernamePattern = /^[a-zA-Z0-9_]+$/;
		let emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
		if(form["username-email"].value.trim() === ""){
			document.getElementById("username-email-error").textContent = "Please enter your username / email";
			isValid = false;
		}else if(!usernamePattern.test(form["username-email"].value) && !emailPattern.test(form["username-email"].value)){
			document.getElementById("username-email-error").textContent = "Please enter valid username / email";
			isValid = false;
		}
		
		if(form["password"].value.trim() === ""){
			document.getElementById("password-error").textContent = "Please enter the password";
			isValid = false;
		}
		
		if(isValid === true){
			form.submit();
		}
	});
}
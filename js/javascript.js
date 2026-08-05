/* JavaScript 通常放在 </body> 前：

<body>
    <!-- Your HTML content -->
    <script src="../js/script.js"></script>
</body>

原因：浏览器会先建立 HTML 元素，然后 JavaScript 才操作它们。
*/

/*validateRegister可能要加的东西: 
- 密码字数限制
- username不能包含什么字符
- 检查username/email是否被注册过*/
function validateRegister(){
	isValid = true;
	var form = document.getElementById("register-form");
	
	document.querySelectorAll("#register-form div").forEach(function(div){
		div.textContent = "";
	});
	
	if(form["username"].value.trim() === ""){
		document.getElementById("username-error").textContent = "Please enter your username";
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
	
	if(form["comfirm-password"].value.trim() === ""){
		document.getElementById("comfirm-password-error").textContent = "Please enter password again to comfirm";
		isValid = false;
	}else if(form["comfirm-password"].value !== form["password"].value){
		document.getElementById("comfirm-password-error").textContent = "The comfirm password must same with the password.";
		isValid = false;
	}
	
	if(isValid == true){
		form.submit();
	}
}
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
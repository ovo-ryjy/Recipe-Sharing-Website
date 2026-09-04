let email_form = document.getElementById("email-form");

if(email_form){

    email_form.addEventListener("submit", function(event){

        event.preventDefault();

        let form = email_form;
        let isValid = true;

        const language = localStorage.getItem("language") || "en";

        // Clear error
        document.getElementById("email-error").textContent = "";

        let emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

        let currentEmail = form["current_email"].value.trim();
        let newEmail = form["new_email"].value.trim();

        // Check empty
        if(newEmail === ""){

            document.getElementById("email-error").textContent =
                translations[language].email_error;

            isValid = false;

        // Check email format
        }else if(!emailPattern.test(newEmail)){

            document.getElementById("email-error").textContent =
                translations[language].email_invalid_error;

            isValid = false;

        // Check same as current email
        }else if(newEmail.toLowerCase() === currentEmail.toLowerCase()){

            document.getElementById("email-error").textContent =
                translations[language].email_same_error;

            isValid = false;
        }

        if(isValid === true){
            form.submit();
        }

    });

}
/*================================================================================================================

This JavaScript is used for the register page
to validate user inputs (username, email, password, confirm password)
and display error messages for invalid input.

Database duplicate checking for username and email
is handled by PHP.

================================================================================================================*/

let register_form = document.getElementById("register-form");

if (register_form) {

    register_form.addEventListener("submit", function(event) {

        event.preventDefault();

        let form = register_form;
        let isValid = true;


        document
            .querySelectorAll("#register-form .error")
            .forEach(function(div) {

                div.textContent = "";

            });


        const language =
            localStorage.getItem("language") || "en";


        // Username validation

        let usernamePattern =
            /^[a-zA-Z0-9_]+$/;


        if (
            form["username"].value.trim() === ""
        ) {

            document
                .getElementById("username-error")
                .textContent =
                translations[language].username_error;

            isValid = false;

        } else if (
            !usernamePattern.test(
                form["username"].value.trim()
            )
        ) {

            document
                .getElementById("username-error")
                .textContent =
                translations[language].username_format_error;

            isValid = false;
        }


        // Email validation

        let emailPattern =
            /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;


        if (
            form["email"].value.trim() === ""
        ) {

            document
                .getElementById("email-error")
                .textContent =
                translations[language].email_error;

            isValid = false;

        } else if (
            !emailPattern.test(
                form["email"].value.trim()
            )
        ) {

            document
                .getElementById("email-error")
                .textContent =
                translations[language].email_invalid_error;

            isValid = false;
        }


        // Password validation

        if (
            form["password"].value.trim() === ""
        ) {

            document
                .getElementById("password-error")
                .textContent =
                translations[language].password_error;

            isValid = false;

        } else if (
            form["password"].value.length < 8
        ) {

            document
                .getElementById("password-error")
                .textContent =
                translations[language].password_length_error;

            isValid = false;
        }


        // Confirm password validation

        if (
            form["confirm-password"].value.trim() === ""
        ) {

            document
                .getElementById("confirm-password-error")
                .textContent =
                translations[language].confirm_password_error;

            isValid = false;

        } else if (
            form["confirm-password"].value !==
            form["password"].value
        ) {

            document
                .getElementById("confirm-password-error")
                .textContent =
                translations[language].confirm_password_match_error;

            isValid = false;
        }


        // Submit form if all inputs are valid

        if (isValid === true) {

            form.submit();

        }

    });

}
<?php

$username_error = '';
$email_error = '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {

    $username = trim($_POST['username'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirm_password = $_POST['confirm-password'] ?? '';

    $username_error = '';
    $email_error = '';

    if (
        $username !== '' &&
        preg_match('/^[a-zA-Z0-9_]+$/', $username) &&
        $email !== '' &&
        filter_var($email, FILTER_VALIDATE_EMAIL) &&
        $password !== '' &&
        strlen($password) >= 8 &&
        $confirm_password !== '' &&
        $password === $confirm_password
    ) {

        $dbHost = 'localhost';
        $dbUser = 'root';
        $dbPass = '';
        $dbName = 'recipe_db';
        $port = 3306;

        $conn = mysqli_connect(
            $dbHost,
            $dbUser,
            $dbPass,
            $dbName,
            $port
        );

        if (!$conn) {

            die(
                'Could not connect to database: ' .
                mysqli_connect_error()
            );

        } else {

            $checkUsernameStatement = mysqli_prepare(
                $conn,
                "SELECT user_id FROM users WHERE username = ?"
            );

            mysqli_stmt_bind_param(
                $checkUsernameStatement,
                "s",
                $username
            );

            mysqli_stmt_execute($checkUsernameStatement);

            $usernameResult =
                mysqli_stmt_get_result($checkUsernameStatement);


            $checkEmailStatement = mysqli_prepare(
                $conn,
                "SELECT user_id FROM users WHERE email = ?"
            );

            mysqli_stmt_bind_param(
                $checkEmailStatement,
                "s",
                $email
            );

            mysqli_stmt_execute($checkEmailStatement);

            $emailResult =
                mysqli_stmt_get_result($checkEmailStatement);


            if (
                mysqli_num_rows($usernameResult) === 0 &&
                mysqli_num_rows($emailResult) === 0
            ) {

                $hashed_password = md5($password);

                $insertStatement = mysqli_prepare(
                    $conn,
                    "INSERT INTO users (username, email, password)
                     VALUES (?, ?, ?)"
                );

                mysqli_stmt_bind_param(
                    $insertStatement,
                    "sss",
                    $username,
                    $email,
                    $hashed_password
                );

                if (mysqli_stmt_execute($insertStatement)) {

                    mysqli_stmt_close($insertStatement);
                    mysqli_stmt_close($checkUsernameStatement);
                    mysqli_stmt_close($checkEmailStatement);
                    mysqli_close($conn);

                    echo "
                        <script>
                            alert('Registration successful.');
                            window.location.href = 'login.php';
                        </script>
                    ";

                    exit();

                } else {

                    echo "
                        <script>
                            alert('Failed to register. Please try again.');
                        </script>
                    ";
                }

                mysqli_stmt_close($insertStatement);

            } else {

                if (mysqli_num_rows($usernameResult) > 0) {

                    $username_error =
                        "Username already exists.";
                }

                if (mysqli_num_rows($emailResult) > 0) {

                    $email_error =
                        "Email already exists.";
                }
            }

            mysqli_stmt_close($checkUsernameStatement);
            mysqli_stmt_close($checkEmailStatement);

            mysqli_close($conn);
        }
    }
}

?>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1.0"
    >

    <title data-i18n="register">
        Register
    </title>

    <link
        rel="stylesheet"
        href="../css/login.css"
    >

</head>


<body>


<?php include('../includes/header.php'); ?>


<form
    id="register-form"
    class="form-container"
    method="post"
    novalidate
>

    <h2 data-i18n="register">
        Register
    </h2>


    <label data-i18n="username">
        Username:
    </label>

    <input
        type="text"
        name="username"
        value="<?php echo htmlspecialchars($username ?? ''); ?>"
        required
    >

    <div
        id="username-error"
        class="error"
    >
        <?php echo htmlspecialchars($username_error); ?>
    </div>


    <label data-i18n="email">
        Email:
    </label>

    <input
        type="email"
        name="email"
        value="<?php echo htmlspecialchars($email ?? ''); ?>"
        required
    >

    <div
        id="email-error"
        class="error"
    >
        <?php echo htmlspecialchars($email_error); ?>
    </div>


    <label data-i18n="password">
        Password:
    </label>

    <input
        type="password"
        name="password"
        required
    >

    <div
        id="password-error"
        class="error"
    ></div>


    <label data-i18n="confirm_password">
        Confirm Password:
    </label>

    <input
        type="password"
        name="confirm-password"
        required
    >

    <div
        id="confirm-password-error"
        class="error"
    ></div>


    <button
        type="submit"
        data-i18n="register"
    >
        Register
    </button>

    <br><br>


    <a
        href="../php/login.php"
        data-i18n="already_account"
    >
        Already have Account? Click here to Login.
    </a>

</form>


<script src="../js/register.js"></script>


</body>

</html>
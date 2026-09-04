<?php

session_start();

require_once "../includes/db.php";

$errorMessage = "";

// Check whether the user is logged in
if (!isset($_SESSION["user_id"])) {

    header("Location: ../php/login.php");
    exit();
}


// Delete account only when the form is submitted
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $userId = $_SESSION["user_id"];

    // Delete only the currently logged-in user
    $stmt = $conn->prepare(
        "DELETE FROM users WHERE user_id = ?"
    );

    $stmt->bind_param("i", $userId);

    if ($stmt->execute()) {

        if ($stmt->affected_rows > 0) {

            // Remove all session data
            $_SESSION = [];

            // Destroy the session
            session_destroy();

            // Redirect to login page
            echo "
                <script>
                    alert('Your account has been deleted successfully.');
                    window.location.href = '../php/login.php';
                </script>
            ";

            exit();

        } else {

            $errorMessage = "Account could not be found.";

        }

    } else {

        $errorMessage = "Unable to delete your account. Please try again.";

    }

    $stmt->close();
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

    <title data-i18n="delete_account">Delete Account</title>

    <link
        rel="stylesheet"
        href="../css/profile.css"
    >

</head>


<body>

<header class="settings-header">

    <button
        class="back-button"
        type="button"
        onclick="window.location.href='settings.php'"
    >
        ←
    </button>

    <h1 data-i18n="delete_account">Delete Account</h1>

</header>


<main class="form-container">

    <h2 data-i18n="delete_your_account">Delete Your Account</h2>

    <p class="delete-warning"
        data-i18n="delete_confirmation">
        Are you sure you want to delete your account? This action cannot be undone.
    </p>


    <?php if ($errorMessage !== ""): ?>

        <p class="error-message">
            <?php echo htmlspecialchars($errorMessage); ?>
        </p>

    <?php endif; ?>


    <form
        method="POST"
        action="delete.php"
        onsubmit="return confirmDelete();"
    >

        <button
            type="button"
            class="cancel-button"
            onclick="window.location.href='settings.php'"
            data-i18n="cancel"
        >
            Cancel
        </button>


        <button
            type="submit"
            class="delete-account-button"
            data-i18n="delete_my_account"
        >
            Delete My Account
        </button>

    </form>

</main>

<script src="../js/language.js"></script>

<script>

function confirmDelete() {

    const language = localStorage.getItem("language") || "en";

    return confirm(
        translations[language].permanent_delete_confirmation
    );

}

</script>


</body>

</html>
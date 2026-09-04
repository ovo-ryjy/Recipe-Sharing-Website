<?php

session_start();

// Check whether the user is logged in
if (!isset($_SESSION['user_id'])) {

    header("Location: ../php/login.php");
    exit();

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

    <title data-i18n="settings">
        Settings
    </title>

    <link
        rel="stylesheet"
        href="../css/profile.css"
    >

</head>


<body>

<header>

    <button class="back-button" 
        onclick="window.location.href='../php/profile.php'"
    >
        ←
    </button>

    <h1
        class="logo"
        data-i18n="settings"
    >
        Settings
    </h1>

</header>


<main class="settings-container">


    <button
        class="setting-item"
        onclick="location.href='language.html'"
        data-i18n="Ilanguage"
    >
        🌐 Language
    </button>


    <button
        class="setting-item"
        onclick="location.href='email.php'"
        data-i18n="Iemail"
    >
        📧 Email
    </button>


    <button
        class="setting-item"
        onclick="location.href='contact.php'"
        data-i18n="Icontact_us"
    >
        📞 Contact Us
    </button>


    <button
        class="setting-item"
        onclick="location.href='terms.html'"
        data-i18n="Iterms_conditions"
    >
        📄 Terms & Conditions
    </button>


    <button
        class="setting-item"
        onclick="location.href='delete.php'"
        data-i18n="Idelete_account"
    >
        🗑 Delete Account
    </button>


    <button
        class="setting-item"
        onclick="confirmLogout()"
        data-i18n="Ilogout"
    >
        🚪 Logout
    </button>


</main>


<script src="../js/language.js"></script>


<script>

function confirmLogout() {

    if (confirm("Are you sure you want to logout?")) {

        window.location.href = "../php/logout.php";

    }

}

</script>


</body>

</html>
<?php

session_start();

/* Check whether user is logged in */
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

$user_id = $_SESSION['user_id'];

$update_success = false;
$update_error = '';

/* Database connection */
$conn = mysqli_connect(
    'localhost',
    'root',
    '',
    'recipe_db',
    3308
);

if (!$conn) {
    die("Database connection failed: " . mysqli_connect_error());
}


/* ========================================================================
   Get current email from database
   ======================================================================== */

$sql = "SELECT email FROM users WHERE user_id = ?";

$stmt = mysqli_prepare($conn, $sql);

mysqli_stmt_bind_param(
    $stmt,
    "i",
    $user_id
);

mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);

$user = mysqli_fetch_assoc($result);

$current_email = $user['email'];

mysqli_stmt_close($stmt);


/* ========================================================================
   Update Email
   ======================================================================== */

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $new_email = trim($_POST['new_email'] ?? '');


    /* Check whether email already exists */
    $sql = "SELECT user_id
            FROM users
            WHERE email = ?
            AND user_id != ?";

    $stmt = mysqli_prepare($conn, $sql);

    mysqli_stmt_bind_param(
        $stmt,
        "si",
        $new_email,
        $user_id
    );

    mysqli_stmt_execute($stmt);

    $result = mysqli_stmt_get_result($stmt);


    if (mysqli_num_rows($result) > 0) {

        $update_error = 'This email is already registered.';

    } else {

        /* Update email */
        $sql = "UPDATE users
                SET email = ?
                WHERE user_id = ?";

        $update_stmt = mysqli_prepare($conn, $sql);

        mysqli_stmt_bind_param(
            $update_stmt,
            "si",
            $new_email,
            $user_id
        );


        if (mysqli_stmt_execute($update_stmt)) {

            $_SESSION['email'] = $new_email;

            echo "
            <script>
                const language = localStorage.getItem('language') || 'en';

                let message;

                if(language === 'ch'){
                    message = '电子邮件地址更新成功。';
                }
                else if(language === 'bm'){
                    message = 'Alamat e-mel berjaya dikemas kini.';
                }
                else{
                    message = 'Email updated successfully.';
                }

                alert(message);
                window.location.href = 'settings.php';
            </script>
            ";

            exit();
        } else {

            $update_error = 'Failed to update email.';
        }

        mysqli_stmt_close($update_stmt);
    }

    mysqli_stmt_close($stmt);
}

mysqli_close($conn);

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title data-i18n="email">Email</title>

    <link rel="stylesheet" href="../css/profile.css">

</head>

<body>

<header class="settings-header">

    <button class="back-button" 
        onclick="window.location.href='settings.php'"
    >
        ←
    </button>

    <h1 data-i18n="email">
        Email
    </h1>

</header>

<main class="form-container">

    <h2 data-i18n="change_email">
        Change Email
    </h2>

    <form
        id="email-form"
        method="POST"
    >

        <label data-i18n="current_email">
            Current Email
        </label>

        <input
            type="email"
            name="current_email"
            value="<?php echo htmlspecialchars($current_email); ?>"
            readonly
        >

        <label data-i18n="new_email">
            New Email
        </label>

        <input
            name="new_email"
        >

        <div id="email-error" class="error">

            <?php echo htmlspecialchars($update_error); ?>

        </div>

        <button
            type="submit"
            data-i18n="save_changes"
        >
            Save Changes
        </button>

    </form>

</main>

<script src="../js/email.js"></script>
<script src="../js/language.js"></script>


<?php if ($update_success): ?>

<script>

    const language = localStorage.getItem("language") || "en";

    alert(
        translations[language].email_updated_successfully
    );

</script>

<?php endif; ?>


</body>

</html>
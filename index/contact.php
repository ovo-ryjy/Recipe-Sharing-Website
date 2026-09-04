<?php

$successMessage = "";
$errorMessage = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    require_once "includes/db.php";

    $name = trim($_POST["name"]);
    $email = trim($_POST["email"]);
    $message = trim($_POST["message"]);

    if ($name == "" || $email == "" || $message == "") {

        $errorMessage = "Please fill in all fields.";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        $errorMessage = "Please enter a valid email address.";

    } else {

        $stmt = $conn->prepare(
            "INSERT INTO contact_messages (name, email, message)
             VALUES (?, ?, ?)"
        );

        $stmt->bind_param("sss", $name, $email, $message);

        if ($stmt->execute()) {

            $successMessage = "Your message has been sent successfully!";

        } else {

            $errorMessage = "Unable to send your message. Please try again.";

        }

        $stmt->close();
    }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Contact Us</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<header class="settings-header">

<button class="back-button" onclick="history.back()">←</button>

<h1>Contact Us</h1>

</header>


<main class="form-container">

<h2>Contact Our Team</h2>


<?php if ($successMessage != ""): ?>

<p class="success-message">
    <?php echo $successMessage; ?>
</p>

<?php endif; ?>


<?php if ($errorMessage != ""): ?>

<p class="error-message">
    <?php echo $errorMessage; ?>
</p>

<?php endif; ?>


<form method="POST" action="contact.php">

<label>Name</label>

<input
    type="text"
    name="name"
    placeholder="Enter your name"
    required
>


<label>Email</label>

<input
    type="email"
    name="email"
    placeholder="Enter your email"
    required
>


<label>Message</label>

<textarea
    name="message"
    placeholder="Type your message here..."
    rows="6"
    required
></textarea>


<button type="submit">
    Send Message
</button>

</form>

</main>

</body>

</html>
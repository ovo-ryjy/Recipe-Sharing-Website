<?php

$successMessage = "";
$errorMessage = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    // Connect to the database
    require_once "../includes/db.php";

    // Get form data
    $name = trim($_POST["name"] ?? "");
    $email = trim($_POST["email"] ?? "");
    $message = trim($_POST["message"] ?? "");

    // Validate form data
    if ($name == "" || $email == "" || $message == "") {

        $errorMessage = "Please fill in all fields.";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        $errorMessage = "Please enter a valid email address.";

    } else {

        // Insert the contact message into the database
        $stmt = $conn->prepare(
            "INSERT INTO contact_messages (name, email, message)
             VALUES (?, ?, ?)"
        );

        $stmt->bind_param("sss", $name, $email, $message);

        if ($stmt->execute()) {

            $successMessage = "Your message has been sent successfully!";

            // Clear form after successful submission
            $name = "";
            $email = "";
            $message = "";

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

    <!-- Profile CSS -->
    <link rel="stylesheet" href="../css/profile.css">

</head>


<body>


<header class="settings-header">

    <button
        class="back-button"
        type="button"
        onclick="history.back()"
    >
        ←
    </button>

    <h1>Contact Us</h1>

</header>


<main class="form-container">

    <h2>Contact Our Team</h2>


    <!-- Success Message -->

    <?php if ($successMessage != ""): ?>

        <p class="success-message">
            <?php echo htmlspecialchars($successMessage); ?>
        </p>

    <?php endif; ?>


    <!-- Error Message -->

    <?php if ($errorMessage != ""): ?>

        <p class="error-message">
            <?php echo htmlspecialchars($errorMessage); ?>
        </p>

    <?php endif; ?>


    <!-- Contact Form -->

    <form method="POST" action="contact.php">


        <label for="name">
            Name
        </label>

        <input
            type="text"
            id="name"
            name="name"
            placeholder="Enter your name"
            value="<?php echo htmlspecialchars($name ?? ""); ?>"
            required
        >


        <label for="email">
            Email
        </label>

        <input
            type="email"
            id="email"
            name="email"
            placeholder="Enter your email"
            value="<?php echo htmlspecialchars($email ?? ""); ?>"
            required
        >


        <label for="message">
            Message
        </label>

        <textarea
            id="message"
            name="message"
            placeholder="Type your message here..."
            rows="6"
            required
        ><?php echo htmlspecialchars($message ?? ""); ?></textarea>


        <button type="submit">
            Send Message
        </button>


    </form>

</main>


</body>

</html>
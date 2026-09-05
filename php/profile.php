<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Recipe Sharing Website</title>

    <link rel="stylesheet" href="../css/profile.css">
</head>

<body>

    <!-- Header -->
    <?php include('../includes/header.php');?>

    <!-- Navigation Menu -->
    <nav id="menu" class="menu">

        <button id="addRecipeButton"
            onclick="window.location.href='../index/post.html'">
            ＋
        </button>

        <button id="favoriteButton"
            onclick="window.location.href='../index/likes.php'">♥</button>

        <button id="savedButton"
            onclick="window.location.href='../index/favorite.php'">★</button>

        <button id="settingsButton"
            onclick="window.location.href='../index/settings.php'">
            ⚙
        </button>

    </nav>

    <!-- Main Content -->
    <main>

        <h2>Welcome to Recipe Sharing Website</h2>

        <p>
            Discover delicious recipes shared by our community.
        </p>

    </main>

</body>
</html>
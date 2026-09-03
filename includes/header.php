<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (isset($_SESSION['user_id'])) {
    $profile_link = "../php/profile.php";
}
else {
    $profile_link = "../php/login.php";
}

?>

<!-- Header -->
<header>

	<link rel="stylesheet" href="../css/header.css">
	
	<h1 class="logo"
		onclick="window.location.href='../php/index.php'"
		data-i18n="recipe_sharing">
		Recipe Sharing</h1>

	<div class="header-right">

		<input
			type="text"
			placeholder=" Search recipe..."
			data-i18n-placeholder="search_recipe"
			class="search-bar"
			onclick="window.location.href='../index/search.php'">

		<button id="profileButton" class="profile-button"
		onclick="window.location.href='<?php echo $profile_link; ?>'">
			👤
		</button>

	</div>

	<script src="../js/language.js"></script>

</header>


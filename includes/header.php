<?php
	session_start();
	if(isset($_SESSION['username']) || isset($_SESSION['email'])){
		$profile_link = "../profile/index.php";
	}else{
		$profile_link = "../login/index.php";
	}
?>

<!-- Header -->
<header>

	<h1 class="logo">Recipe Sharing</h1>

	<div class="header-right">

		<input
			type="text"
			placeholder="Search recipe..."
			class="search-bar"
			onclick="window.location.href='../index/search.html'">

		<button id="profileButton" class="profile-button"
		onclick="window.location.href='../php/register.php'">
			👤
		</button>

	</div>

</header>

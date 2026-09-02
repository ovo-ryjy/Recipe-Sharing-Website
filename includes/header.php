<?php
	session_start();
	if(isset($_SESSION['username']) || isset($_SESSION['email'])){
		$profile_link = "../php/profile.php";
	}else{
		$profile_link = "../php/login.php";
	}
?>

<!-- Header -->
<header>
	
	<h1 class="logo"
		onclick="window.location.href='../php/index.php'">
		Recipe Sharing</h1>

	<div class="header-right">

		<input
			type="text"
			placeholder="Search recipe..."
			class="search-bar"
			onclick="window.location.href='../index/search.html'">

		<button id="profileButton" class="profile-button"
		onclick="window.location.href='<?php echo $profile_link; ?>'">
			👤
		</button>

	</div>

</header>

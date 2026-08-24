<?php
	session_start();
	if(isset($_SESSION['username']) || isset($_SESSION['email'])){
		$profile_link = "../profile/index.php";
	}else{
		$profile_link = "../login/index.php";
	}
?>

<header>
    <h1 onclick = "location.href = '../home/index.php'" class = "logo">Recipe Sharing</h1>
    <div class = "header-right">
        <input type = "text" onclick = "location.href = '../search/search.php'" placeholder = "Search recipe..." class = "search-bar">
        <button id = "profileButton" class = "profile-button" onclick = "location.href = '<?php echo $profile_link; ?>'">👤</button>
    </div>
</header>

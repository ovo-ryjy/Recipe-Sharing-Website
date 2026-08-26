<?php
	session_start();
?>

<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<link rel = "stylesheet" href = "../css/style.css">
	<title>Recipe Sharing</title> 
</head>
<body>
	<?php include('../includes/header.php');?>
	
<div class = "container" id = "search-container">
	<h1 class = "h1_page">Search Recipe</h1>
	<input type = "search" id = "home-search" class = "search-bar" placeholder = "Search recipe... ">
</div>

<div class = "container" id = "recommand-container">
	<h1>Recommanded Recipes</h1>
	<div class = "container" id = "recommand-post-container"></div> <!--display the Recipe post--->
</div>

<script src = "../js/recommand.js"></script>
</body>
</html>
<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<link rel = "stylesheet" href = "./css/style.css">
	<title>Recipe Sharing</title> 
</head>
<body>
	<?php include('includes/header.php');?>
	
	<h1 class = "h1_page">Search Recipe</h1><br>
<div class = "search-container">
	<form>
		<input type = "search" id = "home-search" class = "search-bar"><br>
		<button id = "searchButton">Search</button>
	</form>
</div>

	<article>
		<h1 id = "recommand">Recommanded Recipes</h1>
	</article>
	<div id = "recommand-post-container"></div>

<script src = "./js/javascript.js"></script>
</body>
</html>
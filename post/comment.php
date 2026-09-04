<html lang = "en">
<head>
	<meta charset = "UTF-8">
	<meta name = "viewport" content = "width=device-width, initial-scale=1.0">
	<link rel = "stylesheet" href = "../css/style.css">
</head>
<body>
	<div class = "container" id = "comment-container"> <!-- Comment Section --->
	
		<form id = "comment-form"> <!--User Input Comment--->
			<textarea id = "comment-field" placeholder = "Comment... " required></textarea>
			<input type = "submit" value = "Send" disabled>
		</form>
		
		<select id = "display-order" name = "displayOrder" onchange = "loadComments()"> <!--Selection for Comments Display Order--->
			<option value = "newest">Newest</option>
			<option value = "oldest">Oldest</option>
		</select>
		
		<div class = "container" id = "comments"></div> <!-- Display Comments --->
		
	</div>
	
	<script>
		function loadComments(){
			var order = document.getElementById("display-order").value;
			var ajax = new XMLHttpRequest();
			ajax.open("GET", "getComments.php?id=<?php echo $id; ?>&displayOrder=" + order, true);
			ajax.send();
				
			ajax.onreadystatechange = function(){
				if(ajax.readyState == 4 && ajax.status == 200){
					document.getElementById("comments").innerHTML = ajax.responseText;
				}
			};
		}
		
		loadComments();
	</script>
	
</body>
</html>
window.addEventListener("load", function(){
	loadPost();
});

function loadPost(){
	
	var ajax = new XMLHttpRequest();
	ajax.open("GET", "../post/getRecipes.php", true);
	ajax.send();
		
	ajax.onreadystatechange = function(){
		if(ajax.readyState == 4 && ajax.status == 200){
			document.getElementById("recommand-post-container").innerHTML = ajax.responseText;
			
			var likeBtn = document.querySelectorAll(".like-btn");
			
			likeBtn.forEach(function(button){
				button.addEventListener("click", function(event){
					event.preventDefault();
					event.stopPropagation();
					
					var recipeId = button.dataset.recipeId;
					
					var likeAjax = new XMLHttpRequest();
					likeAjax.open("GET", "../post/like.php?recipe_id=" + recipeId, true);
					likeAjax.send();
					likeAjax.onreadystatechange = function(){
						if(likeAjax.readyState == 4 && likeAjax.status == 200){
							if(likeAjax.responseText == "error"){
								alert('You have to login account to use this function. ');
								window.location.href = '../php/login.php';
							}else if(likeAjax.responseText == "liked"){
								button.textContent = "♥";
							}else if(likeAjax.responseText == "unliked"){
								button.textContent = "♡";
							}
						}
					};
				});
			});
				
			var favoriteBtn = document.querySelectorAll(".favorite-btn");
			
			favoriteBtn.forEach(function(button){
				button.addEventListener("click", function(event){
					event.preventDefault();
					event.stopPropagation();
					
					var recipeId = button.dataset.recipeId;
					
					var favoriteAjax = new XMLHttpRequest();
					favoriteAjax.open("GET", "../post/favorite.php?recipe_id=" + recipeId, true);
					favoriteAjax.send();
					favoriteAjax.onreadystatechange = function(){
						if(favoriteAjax.readyState == 4 && favoriteAjax.status == 200){
							if(favoriteAjax.responseText == "error"){
								alert('You have to login account to use this function. ');
								window.location.href = '../php/login.php';
							}else if(favoriteAjax.responseText == "stared"){
								button.textContent = "★";
							}else if(favoriteAjax.responseText == "unstared"){
								button.textContent = "☆";
							}
						}
					};
				});
			});
		}
	};
}
	
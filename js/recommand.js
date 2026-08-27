window.addEventListener("load", function(){
	loadPost();
});

function loadPost(){
	
	fetch("getReceipt.php")
		.then(response => response.json())
		.then(posts => {
			let recommand = document.getElementById("recommand-container");
			
			posts.forEach(function(post){
				
			
				let article = document.createElement("article");
				article.className = "recommand-post";
				article.onclick = function(){
					location.href = "../recipe.php?id=" + ${post.recipe_id};
				}
				
				let likeBtn = document.createElement("button");
				likeBtn.className = "recommand-post-btn";
				likeBtn.id = "like-btn";
				likeBtn.onclick = addLike;
				
				
				let favoriteBtn = document.createElement("button");
				favoriteBtn.className = "recommand-post-btn";
				favoriteBtn.id = "favorite-btn";
				favoriteBtn.onclick = addFavorite;
				
				
				
				recommand.appendChild(article);
			});
					
		});
	
}

function addLike(){
	
}

function addFavorite(){
	this.classList.toggle("favorite");
}
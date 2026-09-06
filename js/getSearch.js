window.addEventListener("load", function(){

    loadPost();

});


function loadPost(){

    var ajax = new XMLHttpRequest();

    // Get search values from URL
    var params = new URLSearchParams(window.location.search);

    var ingredient = params.get("ingredient") || "";
    var category = params.get("category") || "";
    var cookingMethod = params.get("cookingMethod") || "";


    // Build search URL
    var url =
        "../php/search.php"
        + "?ingredient=" + encodeURIComponent(ingredient)
        + "&category=" + encodeURIComponent(category)
        + "&cookingMethod=" + encodeURIComponent(cookingMethod);


    ajax.open("GET", url, true);

    ajax.send();


    ajax.onreadystatechange = function(){

        if(ajax.readyState == 4 && ajax.status == 200){

            document.getElementById(
                "recommand-post-container"
            ).innerHTML = ajax.responseText;


            setupLikeButtons();

            setupFavoriteButtons();

        }

    };

}


// ====================================
// Like
// ====================================

function setupLikeButtons(){

    var likeBtn =
        document.querySelectorAll(".like-btn");


    likeBtn.forEach(function(button){

        button.addEventListener("click", function(event){

            event.preventDefault();

            event.stopPropagation();

            // Check login
            if(button.dataset.loggedIn === "0"){
                window.location.href = "../php/login.php";
                return;
            }

            var recipeId =
                button.dataset.recipeId;


            var likeAjax =
                new XMLHttpRequest();


            likeAjax.open(
                "GET",
                "../post/like.php?recipe_id="
                + recipeId,
                true
            );


            likeAjax.send();


            likeAjax.onreadystatechange =
                function(){

                    if(
                        likeAjax.readyState == 4
                        &&
                        likeAjax.status == 200
                    ){

                        if(
                            likeAjax.responseText
                            == "liked"
                        ){

                            button.textContent = "♥";

                        }

                        else if(
                            likeAjax.responseText
                            == "unliked"
                        ){

                            button.textContent = "♡";

                        }

                    }

                };

        });

    });

}


// ====================================
// Favourite
// ====================================

function setupFavoriteButtons(){

    var favoriteBtn =
        document.querySelectorAll(".favorite-btn");


    favoriteBtn.forEach(function(button){

        button.addEventListener("click", function(event){

            event.preventDefault();

            event.stopPropagation();

            // Check login
            if(button.dataset.loggedIn === "0"){
                window.location.href = "../php/login.php";
                return;
            }

            var recipeId =
                button.dataset.recipeId;


            var favoriteAjax =
                new XMLHttpRequest();


            favoriteAjax.open(
                "GET",
                "../post/favorite.php?recipe_id="
                + recipeId,
                true
            );


            favoriteAjax.send();


            favoriteAjax.onreadystatechange =
                function(){

                    if(
                        favoriteAjax.readyState == 4
                        &&
                        favoriteAjax.status == 200
                    ){

                        if(
                            favoriteAjax.responseText
                            == "stared"
                        ){

                            button.textContent = "★";

                        }

                        else if(
                            favoriteAjax.responseText
                            == "unstared"
                        ){

                            button.textContent = "☆";

                        }

                    }

                };

        });

    });

}
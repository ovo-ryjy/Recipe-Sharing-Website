// Get elements
const profileButton = document.getElementById("profileButton");
const menu = document.getElementById("menu");

// Toggle menu when profile button is clicked
profileButton.addEventListener("click", function () {
    if (menu.style.display === "flex") {
        menu.style.display = "none";
    } else {
        menu.style.display = "flex";
    }
});


// Temporary navigation for buttons 
document.getElementById("settingsButton").addEventListener("click", function () {
    window.location.href = "settings.html";
});

document.getElementById("loginButton").addEventListener("click", function () {
    alert("Login / Sign In page will be added by teammate.");
});

document.getElementById("favoriteButton").addEventListener("click", function () {
    alert("Favourite recipes page will be added later.");
});

document.getElementById("savedButton").addEventListener("click", function () {
    alert("Saved recipes page will be added later.");
});

document.getElementById("addRecipeButton").addEventListener("click", function () {
    alert("Add Recipe feature will be connected later.");
});

const saveLanguageButton = document.getElementById("saveLanguageButton");

if (saveLanguageButton) {

    saveLanguageButton.addEventListener("click", function () {

        alert("Language preference saved successfully!");

    });

}
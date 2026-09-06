<!DOCTYPE html>
<html>
    <head>
        <title data-i18n="search_recipe">Search Recipe</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="../css/search.css">
    </head>

    <body>
        <?php include('../includes/header.php');?>

        <form action="../index/getSearch.php" method="GET">

        <div class="search-container">
            <!-- $query use name -->
            <input type="text" id="searchBox" name="ingredient" 
                placeholder="Searching recipe/ingredient..."
                data-i18n-placeholder="search_placeholder">

            <button type="submit" id="searchButton"
                data-i18n="search"
                >
                Search
            </button>

            <input type="hidden" name="category">
            <input type="hidden" name="cookingMethod">

         </div>

        <div class="table-container">

            <div class="category">
                <table>
                    <tr><th data-i18n="category">Category       </th></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)"
                        data-i18n="rice"
                        v="Rice">Rice</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)"
                        data-i18n="noodles"
                        v="Noodles">Noodles</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)"
                        data-i18n="meat"
                        v="Meat">Meat</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)"
                        data-i18n="vegetable"
                        v="Vegetable">Vegetable</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)"
                        data-i18n="dessert"
                        v="Dessert">Dessert</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)"
                        data-i18n="beverage"
                        v="Beverage">Beverage</button></td></tr>
                </table>
            </div>

            <div class="cookingMethod">
                <table>
                    <tr><th data-i18n="cooking_method">Cooking Method </th></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)"
                        data-i18n="fry"
                        v="Fry">Fry</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)"
                        data-i18n="deep_fry"
                        v="Deep Fry">Deep Fry</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)"
                        data-i18n="steam"
                        v="Steam">Steam</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)"
                        data-i18n="boil"
                        v="Boil">Boil</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)"
                        data-i18n="bake"
                        v="Bake">Bake</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)"
                        data-i18n="blend"
                        v="Blend">Blend</button></td></tr>
                </table>
            </div>

        </div>
        </form>
        <script src="../js/search.js"></script>
    </body>
</html>
<!DOCTYPE html>
<html>
    <head>
        <title>search</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="../css/search.css">
    </head>

    <body>
        <?php include('../includes/header.php');?>

        <form action="../php/search.php" method="GET">

        <div class="search-container">
            <!-- $query use name -->
            <input type="text" id="searchBox" name="ingredient" placeholder="Searching recipe/ingredient...">

            <button type="submit" id="searchButton">Search</button>

            <input type="hidden" name="category">
            <input type="hidden" name="cookingMethod">

         </div>

        <div class="table-container">

            <div class="category">
                <table>
                    <tr><th>Category       </th></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)">Rice</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)">Noodles</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)">Meat</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)">Vegetable</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)">Dessert</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCategory(this)">Beverage</button></td></tr>
                </table>
            </div>

            <div class="cookingMethod">
                <table>
                    <tr><th>Cooking Method </th></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)">Fry</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)">Deep Fry</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)">Steam</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)">Boil</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)">Bake</button></td></tr>
                    <tr><td><button type="button" class="btn" onclick="selectCookingMethod(this)">Blend</button></td></tr>
                </table>
            </div>

        </div>
        </form>
        <script src="../js/search.js"></script>
    </body>
</html>
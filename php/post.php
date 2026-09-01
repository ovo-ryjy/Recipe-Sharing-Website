<?php

$conn = mysqli_connect('localhost','root','','recipe_db',3308); 

if (!$conn){ 
    die('Connection failed: '.mysqli_connect_error()); 
}

$conn->set_charset("utf8mb4");
/*是指在 PHP 中将数据库连接的字符编码设置为 ，
utf8mb4以便它可以正确读取和写入所有标准字符，
包括中文字符、特殊符号和表情符号。 */

session_start();

// =====================================
// CHECK REQUEST METHOD
// =====================================

if ($_SERVER["REQUEST_METHOD"] !== "POST") {

    die("Invalid request.");

}



// =====================================
// GET FORM DATA
// =====================================

$user_id =
    intval(
        $_POST["user_id"]
    );


$recipe_name =
    trim(
        $_POST["recipe_name"]
    );


$category =
    $_POST["category"] ?? null;


$cookingMethod =
    $_POST["cookingMethod"] ?? null;


$step =
    trim(
        $_POST["step"]
    );


$ingredient_names =
    $_POST["ingredient_name"] ?? [];


$amounts =
    $_POST["amount"] ?? [];




// =====================================
// VALIDATION
// =====================================

if (
    empty($recipe_name)
    ||
    empty($step)
) {

    die(
        "Recipe name and cooking steps are required."
    );

}



// =====================================
// START TRANSACTION
// =====================================

$conn->begin_transaction();


try {


    // =====================================
    // INSERT INTO RECIPES
    // =====================================

    $sql = "

        INSERT INTO recipes
        (
            recipe_name,
            category,
            cooking_method,
            step,
            user_id
        )

        VALUES
        (
            ?,
            ?,
            ?,
            ?,
            ?
        )

    ";


    $stmt =
        $conn->prepare(
            $sql
        );


    $stmt->bind_param(

        "ssssi",

        $recipe_name,

        $category,

        $cookingMethod,

        $step,

        $user_id

    );


    $stmt->execute();


    // Get new recipe ID

    $recipe_id =
        $conn->insert_id;


    $stmt->close();




    // =====================================
    // UPLOAD MULTIPLE IMAGES
    // =====================================

    if (

        isset($_FILES["images"])

        &&

        !empty($_FILES["images"]["name"][0])

    ) {


        $upload_folder =
            "../images/";


        // Create uploads folder
        if (

            !is_dir(
                $upload_folder
            )

        ) {


            mkdir(

                $upload_folder,

                0777,

                true

            );

        }


        // Allowed image types

        $allowed_extensions = [

            "jpg",

            "jpeg",

            "png",

            "gif",

            "webp"

        ];


        // Loop through all uploaded images

        foreach (

            $_FILES["images"]["name"]

            as

            $key => $image_name

        ) {


            // Skip upload errors

            if (

                $_FILES["images"]["error"][$key]

                !==

                UPLOAD_ERR_OK

            ) {

                continue;

            }


            $temporary_name =

                $_FILES["images"]["tmp_name"][$key];


            // Get file extension

            $extension =

                strtolower(

                    pathinfo(

                        $image_name,

                        PATHINFO_EXTENSION

                    )

                );


            // Check extension

            if (

                !in_array(

                    $extension,

                    $allowed_extensions

                )

            ) {

                continue;

            }


            // Generate unique file name

            $new_image_name =

                uniqid(

                    "recipe_",

                    true

                )

                .

                "."

                .

                $extension;


            $image_path =

                $upload_folder

                .

                $new_image_name;


            // Move image to uploads folder

            if (

                move_uploaded_file(

                    $temporary_name,

                    $image_path

                )

            ) {


                // Insert image record

                $image_sql = "

                    INSERT INTO recipe_images

                    (

                        recipe_id,

                        image_path

                    )

                    VALUES

                    (

                        ?,

                        ?

                    )

                ";


                $image_stmt =

                    $conn->prepare(

                        $image_sql

                    );


                $image_stmt->bind_param(

                    "is",

                    $recipe_id,

                    $image_path

                );


                $image_stmt->execute();


                $image_stmt->close();

            }

        }

    }



    // =====================================
    // INGREDIENTS
    // =====================================

    for (

        $i = 0;

        $i < count(
            $ingredient_names
        );

        $i++

    ) {


        $ingredient_name =

            trim(

                $ingredient_names[$i]

            );


        $amount =

            trim(

                $amounts[$i]

            );


        // Skip empty ingredient

        if (

            empty(
                $ingredient_name
            )

        ) {

            continue;

        }




        // =================================
        // CHECK INGREDIENT EXISTS
        // =================================

        $check_sql = "

            SELECT ingredient_id

            FROM ingredients

            WHERE ingredient_name = ?

        ";



        $check_stmt =

            $conn->prepare(

                $check_sql

            );



        $check_stmt->bind_param(

            "s",

            $ingredient_name

        );


        $check_stmt->execute();


        $result =

            $check_stmt
            ->get_result();



        // =================================
        // INGREDIENT EXISTS
        // =================================

        if (

            $result->num_rows > 0

        ) {


            $row =

                $result
                ->fetch_assoc();



            $ingredient_id =

                $row[
                    "ingredient_id"
                ];

        }


        // =================================
        // NEW INGREDIENT
        // =================================

        else {


            $insert_ingredient_sql = "

                INSERT INTO ingredients

                (
                    ingredient_name
                )

                VALUES

                (
                    ?
                )

            ";



            $ingredient_stmt =

                $conn->prepare(

                    $insert_ingredient_sql

                );



            $ingredient_stmt->bind_param(

                "s",

                $ingredient_name

            );


            $ingredient_stmt->execute();



            $ingredient_id =

                $conn->insert_id;



            $ingredient_stmt->close();

        }


        $check_stmt->close();




        // =================================
        // CONNECT RECIPE + INGREDIENT
        // =================================

        $recipe_ingredient_sql = "

            INSERT INTO recipe_ingredients

            (
                recipe_id,
                ingredient_id,
                amount
            )

            VALUES

            (
                ?,
                ?,
                ?
            )

        ";



        $recipe_ingredient_stmt =

            $conn->prepare(

                $recipe_ingredient_sql

            );



        $recipe_ingredient_stmt->bind_param(

            "iis",

            $recipe_id,

            $ingredient_id,

            $amount

        );


        $recipe_ingredient_stmt->execute();


        $recipe_ingredient_stmt->close();

    }




    // =====================================
    // COMMIT TRANSACTION
    // =====================================

    $conn->commit();



    // =====================================
    // REDIRECT
    // =====================================

    header(

        "Location: recipe.php?id="

        .

        $recipe_id

    );


    exit();


}

catch (
    Exception $e
) {


    // =====================================
    // ROLLBACK
    // =====================================

    $conn->rollback();


    die(

        "Error: "

        .

        $e->getMessage()

    );

}


$conn->close();

?>
<?php

$conn = mysqli_connect('localhost','root','','recipe_db',3308); 

if (!$conn){ 
    die('Connection failed: '.mysqli_connect_error()); 
}

$conn->set_charset("utf8mb4");
/*是指在 PHP 中将数据库连接的字符编码设置为 ，
utf8mb4以便它可以正确读取和写入所有标准字符，
包括中文字符、特殊符号和表情符号。 */

// Session 可以用于储存用户登录状态等信息
session_start();


// =====================================
// CHECK LOGIN
// =====================================

if (!isset($_SESSION["user_id"])) {
    die("Please login first.");
}

$user_id =
    intval(
        $_SESSION["user_id"]
    );


// =====================================
// CHECK REQUEST METHOD
// =====================================

if ($_SERVER["REQUEST_METHOD"] !== "POST") {

    die("Invalid request.");

}


// =====================================
// GET FORM DATA
// =====================================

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
) {
    die(
        "Recipe name are required."
    );
}


// =====================================
// START TRANSACTION
// =====================================

// 开始数据库事务
// 如果后面的 SQL 操作发生错误
// 可以使用 rollback() 撤销之前的操作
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

    // 预处理 SQL Query
    // prepare() 可以避免 SQL Injection
    $stmt = $conn->prepare($sql);

    // 将 PHP 变量绑定到 SQL 的 ?
    $stmt->bind_param(

        // s = String
        // s = String
        // s = String
        // s = String
        // i = Integer
        "ssssi",

        $recipe_name,

        $category,

        $cookingMethod,

        $step,

        $user_id
    );

    // 执行 INSERT SQL
    $stmt->execute();

    // 获取刚刚新增的 recipe ID
    // insert_id 会返回 AUTO_INCREMENT 产生的 ID
    $recipe_id = $conn->insert_id;

    // 关闭 Prepared Statement
    $stmt->close();


    // =====================================
    // UPLOAD MULTIPLE IMAGES
    // =====================================

    // 检查 images 是否存在
    // 并且检查第一个图片是否不是空的
    if (
        isset($_FILES["images"])
        &&
        !empty($_FILES["images"]["name"][0])
    ) {
        $upload_folder = "../images/";

        // 检查 images 文件夹是否存在
        if (
            !is_dir($upload_folder)
        ) {

            // 如果文件夹不存在，则创建文件夹
            mkdir(
                // 文件夹路径
                $upload_folder,

                // 文件权限
                0777,

                // true 表示允许创建多层文件夹
                true
            );
        }


        // 允许上传的图片格式
        $allowed_extensions = [

            "jpg",

            "jpeg",

            "png",

            "gif",

            "webp"
        ];


        // 遍历所有用户上传的图片
        foreach (
            // 获取所有图片的名称
            $_FILES["images"]["name"]

            as

            // $key = 图片数组的 index
            // $image_name = 图片原本的名称
            $key => $image_name
        ) {
            // 检查该图片是否成功上传
            if (
                // 如果上传状态不是 UPLOAD_ERR_OK
                $_FILES["images"]["error"][$key] !== UPLOAD_ERR_OK
            ) {
                // 如果图片上传失败，跳过该图片
                continue;
            }

            // 获取 PHP 临时储存的图片路径
            $temporary_name = $_FILES["images"]["tmp_name"][$key];

            // 获取图片文件扩展名
            // 例如 picture.jpg → jpg
            $extension =
                strtolower(
                    pathinfo(
                        // 图片名称
                        $image_name,
                        
                        // 获取文件扩展名
                        PATHINFO_EXTENSION
                    )
                );


            // 检查图片扩展名是否在允许的格式中
            if (
                !in_array(
                    // 当前图片的 extension
                    $extension,

                    // 允许的 extensions
                    $allowed_extensions
                )
            ) {
                // 如果格式不允许，则跳过
                continue;
            }


            // 生成唯一的图片名称
            // uniqid() 可以避免不同用户上传相同名称的图片
            $new_image_name =

                uniqid(
                    // 图片名称前缀
                    "recipe_",

                    // true 表示产生更高唯一性的 ID
                    true
                )

                .

                // 加上 .
                "."

                .

                // 加上图片扩展名
                $extension;

            // 建立完整图片储存路径
            $image_path =
                // 文件夹路径
                $upload_folder
                .
                // 图片新名称
                $new_image_name;


            // 将图片从临时文件夹移动到 images 文件夹
            if (
                move_uploaded_file(
                    // PHP 临时图片路径
                    $temporary_name,

                    // 最终储存位置
                    $image_path
                )
            ) {
                // SQL：将图片资料存入 recipe_images 表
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

                // 预处理 SQL
                $image_stmt =
                    $conn->prepare(
                        $image_sql
                    );

                // 绑定 SQL 参数
                $image_stmt->bind_param(

                    // i = Integer
                    // s = String
                    "is",

                    // 第一个 ? = recipe_id
                    $recipe_id,

                    // 第二个 ? = image_path
                    $image_path
                );
                
                // 执行 INSERT
                $image_stmt->execute();

                // 关闭 Statement
                $image_stmt->close();
            }
        }
    }


    // =====================================
    // INGREDIENTS
    // =====================================
    
    // 循环所有 ingredient_name
    for (
        // 从第一个 ingredient 开始
        $i = 0;

        // 当 i 小于 ingredient 数量时继续
        $i < count($ingredient_names);

        // 每次循环 i + 1
        $i++
    ) {
        // 获取当前 ingredient 名称
        // trim() 删除前后的空格
        $ingredient_name =
            trim(
                $ingredient_names[$i]
            );

        // 获取对应的 amount
        $amount =
            trim(
                $amounts[$i]
            );

        // 如果 ingredient 名称为空
        if (empty($ingredient_name)) {

            // 跳过这个 ingredient
            continue;
        }


        // =================================
        // CHECK INGREDIENT EXISTS
        // 检查 Ingredient 是否已经存在
        // =================================

        // SQL 查询
        // 根据 ingredient_name 查找 ingredient_id
        $check_sql = "

            SELECT ingredient_id

            FROM ingredients

            WHERE ingredient_name = ?

        ";


        // 预处理 SQL
        $check_stmt = $conn->prepare($check_sql);

        // 将 ingredient_name 放入 SQL 的 ?
        $check_stmt->bind_param(

            // s = String
            "s",

            // ingredient 名称
            $ingredient_name
        );

        // 执行查询
        $check_stmt->execute();

        // 获取 SQL 查询结果
        $result = $check_stmt->get_result();


        // =================================
        // INGREDIENT EXISTS
        // 如果 Ingredient 已经存在
        // =================================
        if (
            // 如果查询结果有至少一行
            $result->num_rows > 0
        ) {
            // 获取查询结果的一行资料
            $row =
                $result
                ->fetch_assoc();

            // 获取已经存在的 ingredient_id
            $ingredient_id =
                $row[
                    "ingredient_id"
                ];
        }

        // =================================
        // NEW INGREDIENT
        // 如果 Ingredient 不存在
        // =================================
        else {
            // SQL：新增 ingredient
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

            // 预处理 SQL
            $ingredient_stmt =
                $conn->prepare(
                    $insert_ingredient_sql
                );

            // 绑定 ingredient_name
            $ingredient_stmt->bind_param(

                // s = String
                "s",

                // ingredient 名称
                $ingredient_name
            );

            // 执行 INSERT
            $ingredient_stmt->execute();

            // 获取刚刚新增的 ingredient_id
            $ingredient_id = $conn->insert_id;

            // 关闭 Statement
            $ingredient_stmt->close();
        }

        // 关闭检查 Ingredient 的 Statement
        $check_stmt->close();


        // =================================
        // CONNECT RECIPE + INGREDIENT
        // 建立 Recipe 和 Ingredient 的关系
        // =================================

        // SQL：新增数据到 recipe_ingredients
        // 这是 Recipe 和 Ingredient 之间的关联表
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

        // 预处理 SQL
        $recipe_ingredient_stmt =
            $conn->prepare(
                $recipe_ingredient_sql
            );

        // 绑定 SQL 参数
        $recipe_ingredient_stmt->bind_param(

            // i = Integer → recipe_id
            // i = Integer → ingredient_id
            // s = String → amount
            "iis",

            // 第一个 ?
            $recipe_id,

            // 第二个 ?
            $ingredient_id,

            // 第三个 ?
            $amount
        );

        // 执行 INSERT
        $recipe_ingredient_stmt->execute();

        // 关闭 Statement
        $recipe_ingredient_stmt->close();
    }


    // =====================================
    // COMMIT TRANSACTION
    // 提交 Transaction
    // =====================================

    // 如果所有数据库操作都成功
    // 将 Transaction 正式保存到数据库
    $conn->commit();



    // =====================================
    // REDIRECT
    // 页面跳转
    // =====================================

    // 跳转到 recipe.php
    // 并且将刚刚新增的 recipe_id 通过 GET 参数传过去
    // 例如：recipe.php?id=5
    header(
        "Location: profile.php?id="
        .
        $recipe_id
    );

    // 停止 PHP 程序
    exit();
}


// 如果 try 里面发生 Exception
catch (
    Exception $e
) {
    // =====================================
    // ROLLBACK
    // 回滚 Transaction
    // =====================================

    // 如果发生错误
    // 撤销之前所有还没有 commit 的数据库操作
    $conn->rollback();

    // 停止程序并显示错误信息
    die(
        "Error: "
        .
        // 获取 Exception 的错误信息
        $e->getMessage()
    );
}

// 关闭数据库连接
$conn->close();

?>
// =====================================
// CATEGORY & COOKING METHOD TOGGLE
// =====================================
/*
    JavaScript 要这样：
    document.getElementsByName("category")[0].value

    因为：
    document.getElementsByName("category")
    返回的是一个 集合（NodeList / HTMLCollection）。

    即使页面只有一个：
    <input name="category">

    JavaScript 仍然把它当成可能有多个元素：

    document.getElementsByName("category")[0]

    所以必须 [0]。
*/

function selectCategory(button){

    let group = button.closest(".option-group");
    let buttons = group.querySelectorAll(".btn");

    let value = button.getAttribute("v");

    if(button.classList.contains("active")){
        button.classList.remove("active");

        document.getElementsByName('category')[0].value = "";
    }
    else{
        buttons.forEach(function(btn){
            btn.classList.remove("active");
        });

        button.classList.add("active");

        document.getElementsByName('category')[0].value = value;
    }
}

function selectCookingMethod(button){

    let group = button.closest(".option-group");
    let buttons = group.querySelectorAll(".btn");

    let value = button.getAttribute("v");

    if(button.classList.contains("active")){
        button.classList.remove("active");

        document.getElementsByName('cookingMethod')[0].value = "";
    }
    else{
        buttons.forEach(function(btn){
            btn.classList.remove("active");
        });

        button.classList.add("active");

        document.getElementsByName('cookingMethod')[0].value = value;
    }
}


// =====================================
// ADD INGREDIENT
// =====================================

const addIngredientButton =
    document.getElementById(
        "addIngredient"
    );


const ingredientContainer =
    document.getElementById(
        "ingredientContainer"
    );



addIngredientButton.addEventListener(
    "click",
    function() {


        const ingredientRow =
            document.createElement(
                "div"
            );


        ingredientRow.className =
            "ingredient-row";


        ingredientRow.innerHTML = `

            <input
                type="text"
                name="ingredient_name[]"
                placeholder="Ingredient"
                data-i18n-placeholder="ingredient"
            >

            <input
                type="text"
                name="amount[]"
                placeholder="Amount"
                data-i18n-placeholder="amount"
            >

            <button
                type="button"
                class="remove-ingredient"
            >
                ×
            </button>

        `;


        ingredientContainer.appendChild(
            ingredientRow
        );

        
        // Apply current language to the new inputs
        const language =
            localStorage.getItem("language") || "en";

        applyLanguage(language);
    }
);



// =====================================
// REMOVE INGREDIENT
// =====================================

ingredientContainer.addEventListener(
    "click",
    function(event) {


        if (
            event.target.classList.contains(
                "remove-ingredient"
            )
        ) {


            const rows =
                ingredientContainer.querySelectorAll(
                    ".ingredient-row"
                );


            // Keep at least one row

            if (
                rows.length > 1
            ) {


                event.target
                    .closest(
                        ".ingredient-row"
                    )
                    .remove();


            }


        }


    }
);



// =====================================
// MULTIPLE IMAGE UPLOAD & PREVIEW
// =====================================

const imageInput =
    document.getElementById(
        "imageInput"
    );


const imagePreview =
    document.getElementById(
        "imagePreview"
    );


// Store all selected images

let selectedImages = [];


// =====================================
// SELECT IMAGES
// =====================================

imageInput.addEventListener(
    "change",
    function () {


        const newImages =
            Array.from(
                imageInput.files
            );


        newImages.forEach(
            function (file) {


                if (

                    file.type.startsWith(
                        "image/"
                    )

                ) {


                    selectedImages.push(
                        file
                    );


                }


            }
        );


        displayImages();


        updateImageInput();


    }
);


// =====================================
// DISPLAY IMAGES
// =====================================

function displayImages() {


    imagePreview.innerHTML = "";


    selectedImages.forEach(
        function (
            file,
            index
        ) {


            const previewBox =
                document.createElement(
                    "div"
                );


            previewBox.className =
                "preview-container";


            const image =
                document.createElement(
                    "img"
                );


            image.src =
                URL.createObjectURL(
                    file
                );


            const removeButton =
                document.createElement(
                    "button"
                );


            removeButton.type =
                "button";


            removeButton.className =
                "remove-image";


            removeButton.innerHTML =
                "×";


            removeButton.addEventListener(
                "click",
                function () {


                    selectedImages.splice(

                        index,

                        1

                    );


                    displayImages();


                    updateImageInput();


                }
            );


            previewBox.appendChild(
                image
            );


            previewBox.appendChild(
                removeButton
            );


            imagePreview.appendChild(
                previewBox
            );


        }
    );


}


// =====================================
// UPDATE FILE INPUT
// =====================================

function updateImageInput() {


    const dataTransfer =
        new DataTransfer();


    selectedImages.forEach(
        function (file) {


            dataTransfer.items.add(
                file
            );


        }
    );


    imageInput.files =
        dataTransfer.files;


}
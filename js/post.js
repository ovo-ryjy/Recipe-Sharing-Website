// =====================================
// CATEGORY & COOKING METHOD TOGGLE
// =====================================

function selectCategory(button){

    let group = button.closest("option-group");
    let buttons = group.querySelectorAll(".btn");


    if(button.classList.contains("active")){
        button.classList.remove("active");

        document.getElementsByName('category').value.value = "";
    }
    else{
        buttons.forEach(function(btn){
            btn.classList.remove("active");
        });

        button.classList.add("active");

        document.getElementsByName('category').value = button.innerText;
    }
}

function selectCookingMethod(button){

    let group = button.closest("option-group");
    let buttons = group.querySelectorAll(".btn");


    if(button.classList.contains("active")){
        button.classList.remove("active");

        document.getElementsByName('cookingMethod').value = "";
    }
    else{
        buttons.forEach(function(btn){
            btn.classList.remove("active");
        });

        button.classList.add("active");

        document.getElementsByName('cookingMethod').value = button.innerText;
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
            >

            <input
                type="text"
                name="amount[]"
                placeholder="Amount"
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
// IMAGE PREVIEW
// =====================================

const imageInput =
    document.getElementById(
        "imageInput"
    );


const imagePreview =
    document.getElementById(
        "imagePreview"
    );



imageInput.addEventListener(
    "change",
    function() {


        imagePreview.innerHTML = "";


        const files =
            imageInput.files;


        for (
            let i = 0;
            i < files.length;
            i++
        ) {


            const file =
                files[i];


            const reader =
                new FileReader();


            reader.onload =
                function(event) {


                    const image =
                        document.createElement(
                            "img"
                        );


                    image.src =
                        event.target.result;


                    imagePreview.appendChild(
                        image
                    );


                };


            reader.readAsDataURL(
                file
            );


        }


    }
);
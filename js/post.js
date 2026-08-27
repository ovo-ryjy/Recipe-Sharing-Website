// =====================================
// CATEGORY TOGGLE
// =====================================

function setupToggleGroup(groupId, inputId) {

    const group =
        document.getElementById(groupId);

    const hiddenInput =
        document.getElementById(inputId);

    const buttons =
        group.querySelectorAll(".option-button");


    buttons.forEach(function(button) {


        button.addEventListener(
            "click",
            function() {


                // Click selected button again
                // → unselect

                if (
                    button.classList.contains("selected")
                ) {

                    button.classList.remove(
                        "selected"
                    );

                    hiddenInput.value = "";

                    return;

                }


                // Remove other selections

                buttons.forEach(
                    function(otherButton) {

                        otherButton.classList.remove(
                            "selected"
                        );

                    }
                );


                // Select current button

                button.classList.add(
                    "selected"
                );


                // Save value

                hiddenInput.value =
                    button.dataset.value;


            }
        );


    });

}



// =====================================
// INITIALIZE TOGGLE GROUPS
// =====================================

setupToggleGroup(
    "categoryGroup",
    "categoryInput"
);


setupToggleGroup(
    "methodGroup",
    "methodInput"
);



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
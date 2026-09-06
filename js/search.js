/* JavaScript 通常放在 </body> 前：

<body>
    <!-- Your HTML content -->
    <script src="../js/script.js"></script>
</body>

原因：浏览器会先建立 HTML 元素，然后 JavaScript 才操作它们。
*/

function selectCategory(button){

    let table = button.closest("table");
    let buttons = table.querySelectorAll(".btn");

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

    let table = button.closest("table");
    let buttons = table.querySelectorAll(".btn");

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


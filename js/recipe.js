const slider = document.querySelector('.recipe-images');
const images = slider.querySelectorAll('img');
const dots = document.querySelectorAll('.image-dot');

let currentIndex = 0;


/* =========================
   Update Image Dots
   ========================= */

function updateDots() {

    dots.forEach((dot, index) => {

        if (index === currentIndex) {
            dot.classList.add('active');
        } else {
            dot.classList.remove('active');
        }

    });

}


/* =========================
   Next Image
   ========================= */

function nextImage() {

    if (currentIndex < images.length - 1) {

        currentIndex++;

        slider.scrollTo({
            left: slider.clientWidth * currentIndex,
            behavior: 'smooth'
        });

        updateDots();
    }

}


/* =========================
   Previous Image
   ========================= */

function previousImage() {

    if (currentIndex > 0) {

        currentIndex--;

        slider.scrollTo({
            left: slider.clientWidth * currentIndex,
            behavior: 'smooth'
        });

        updateDots();
    }

}


/* =========================
   Detect Manual Swipe / Scroll
   ========================= */

slider.addEventListener('scroll', function() {

    const index = Math.round(
        slider.scrollLeft / slider.clientWidth
    );

    if (index !== currentIndex) {

        currentIndex = index;

        updateDots();

    }

});


/* =========================
   Mouse Drag
   ========================= */

let isDown = false;
let startX = 0;
let startScrollLeft = 0;


slider.addEventListener('mousedown', function(e) {

    isDown = true;

    startX = e.pageX - slider.offsetLeft;

    startScrollLeft = slider.scrollLeft;

});


slider.addEventListener('mouseleave', function() {

    isDown = false;

});


slider.addEventListener('mouseup', function() {

    isDown = false;

});


slider.addEventListener('mousemove', function(e) {

    if (!isDown) {
        return;
    }

    e.preventDefault();

    const x = e.pageX - slider.offsetLeft;

    const walk = (x - startX) * 2;

    slider.scrollLeft = startScrollLeft - walk;

});


/* =========================
   Initialize Dots
   ========================= */

updateDots();
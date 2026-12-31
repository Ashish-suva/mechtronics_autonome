(function () {
    var slides = document.querySelectorAll(".site-slider .slide");
    var previousButton = document.getElementById("sliderPrevious");
    var nextButton = document.getElementById("sliderNext");
    var dots = document.querySelectorAll(".slider-dot");
    var currentSlide = 0;
    var slideTimer = null;

    if (!slides.length) {
        return;
    }

    function showSlide(slideIndex) {
        if (slideIndex >= slides.length) {
            slideIndex = 0;
        }

        if (slideIndex < 0) {
            slideIndex = slides.length - 1;
        }

        for (var i = 0; i < slides.length; i++) {
            slides[i].classList.remove("active");

            if (dots[i]) {
                dots[i].classList.remove("active");
            }
        }

        slides[slideIndex].classList.add("active");

        if (dots[slideIndex]) {
            dots[slideIndex].classList.add("active");
        }

        currentSlide = slideIndex;
    }

    function restartSlideTimer() {
        if (slideTimer !== null) {
            window.clearInterval(slideTimer);
        }

        slideTimer = window.setInterval(function () {
            showSlide(currentSlide + 1);
        }, 5000);
    }

    if (previousButton) {
        previousButton.addEventListener("click", function () {
            showSlide(currentSlide - 1);
            restartSlideTimer();
        });
    }

    if (nextButton) {
        nextButton.addEventListener("click", function () {
            showSlide(currentSlide + 1);
            restartSlideTimer();
        });
    }

    for (var dotIndex = 0; dotIndex < dots.length; dotIndex++) {
        dots[dotIndex].addEventListener("click", function () {
            var selectedSlide = parseInt(
                this.getAttribute("data-slide"),
                10
            );

            showSlide(selectedSlide);
            restartSlideTimer();
        });
    }

    showSlide(0);
    restartSlideTimer();
}());
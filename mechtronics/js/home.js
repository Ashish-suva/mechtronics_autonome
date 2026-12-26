(function () {
    var mobileMenuButton = document.getElementById("mobileMenuButton");
    var mainNavigation = document.getElementById("mainNavigation");
    var slides = document.querySelectorAll(".site-slider .slide");
    var dots = document.querySelectorAll(".slider-dot");
    var previousButton = document.getElementById("sliderPrevious");
    var nextButton = document.getElementById("sliderNext");
    var currentSlide = 0;
    var sliderTimer;

    if (mobileMenuButton && mainNavigation) {
        mobileMenuButton.addEventListener("click", function () {
            var isOpen = mainNavigation.classList.toggle("open");

            mobileMenuButton.setAttribute(
                "aria-expanded",
                isOpen ? "true" : "false"
            );

            mobileMenuButton.innerHTML = isOpen ? "&#10005;" : "&#9776;";
        });

        var navigationLinks = mainNavigation.querySelectorAll("a");

        for (var i = 0; i < navigationLinks.length; i++) {
            navigationLinks[i].addEventListener("click", function () {
                if (window.innerWidth <= 900) {
                    mainNavigation.classList.remove("open");
                    mobileMenuButton.setAttribute("aria-expanded", "false");
                    mobileMenuButton.innerHTML = "&#9776;";
                }
            });
        }
    }

    if (slides.length === 0) {
        return;
    }

    function showSlide(index) {
        if (index >= slides.length) {
            index = 0;
        }

        if (index < 0) {
            index = slides.length - 1;
        }

        for (var i = 0; i < slides.length; i++) {
            slides[i].classList.remove("active");

            if (dots[i]) {
                dots[i].classList.remove("active");
            }
        }

        slides[index].classList.add("active");

        if (dots[index]) {
            dots[index].classList.add("active");
        }

        currentSlide = index;
    }

    function startSlider() {
        sliderTimer = window.setInterval(function () {
            showSlide(currentSlide + 1);
        }, 5000);
    }

    function resetSlider() {
        window.clearInterval(sliderTimer);
        startSlider();
    }

    if (previousButton) {
        previousButton.addEventListener("click", function () {
            showSlide(currentSlide - 1);
            resetSlider();
        });
    }

    if (nextButton) {
        nextButton.addEventListener("click", function () {
            showSlide(currentSlide + 1);
            resetSlider();
        });
    }

    for (var j = 0; j < dots.length; j++) {
        dots[j].setAttribute("data-slide", j);

        dots[j].addEventListener("click", function () {
            showSlide(parseInt(this.getAttribute("data-slide"), 10));
            resetSlider();
        });
    }

    showSlide(0);
    startSlider();

    window.addEventListener("resize", function () {
        if (window.innerWidth > 900 && mainNavigation && mobileMenuButton) {
            mainNavigation.classList.remove("open");
            mobileMenuButton.setAttribute("aria-expanded", "false");
            mobileMenuButton.innerHTML = "&#9776;";
        }
    });
}());
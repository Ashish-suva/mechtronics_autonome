(function () {
    var mobileMenuButton = document.getElementById("mobileMenuButton");
    var mainNavigation = document.getElementById("mainNavigation");

    if (!mobileMenuButton || !mainNavigation) {
        return;
    }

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

    window.addEventListener("resize", function () {
        if (window.innerWidth > 900) {
            mainNavigation.classList.remove("open");
            mobileMenuButton.setAttribute("aria-expanded", "false");
            mobileMenuButton.innerHTML = "&#9776;";
        }
    });
}());
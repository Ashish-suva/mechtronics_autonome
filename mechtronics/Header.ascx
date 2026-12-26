<%@ Control Language="C#" %>

<header class="site-header">
    <div class="header-inner">
        <a class="brand" href="<%= ResolveUrl("~/home.aspx#home") %>" aria-label="CNTD home">
            <img class="brand-logo"
                 src="<%= ResolveUrl("~/images/logo.png") %>"
                 alt="CNTD logo" />
        </a>

        <button type="button"
                class="mobile-toggle"
                id="mobileMenuButton"
                aria-controls="mainNavigation"
                aria-expanded="false"
                aria-label="Toggle navigation">
            &#9776;
        </button>

        <nav class="main-nav" id="mainNavigation" aria-label="Main navigation">
            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#siteSlider") %>">
                Home
            </a>

            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#products") %>">
                Products
            </a>

            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#contact") %>">
                Contact
            </a>
            <a class="nav-link" href="about.aspx">
                About
            </a>
        </nav>

        <a class="header-action" href="<%= ResolveUrl("~/Login.aspx") %>">
            Login
        </a>
    </div>
</header>

<script type="text/javascript">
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
</script>


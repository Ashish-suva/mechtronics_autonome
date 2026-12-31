<%@ Control Language="C#" %>

<header class="site-header">
    <div class="header-inner">
        <a class="brand"
            href="<%= ResolveUrl("~/home.aspx#siteSlider") %>"
            aria-label="CNTD home">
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
            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#siteSlider") %>">Home
            </a>

            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#products") %>">Products
            </a>

            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#contact") %>">Contact
            </a>

            <a class="nav-link" href="<%= ResolveUrl("~/about.aspx") %>">About
            </a>
        </nav>

        <a class="header-action" href="<%= ResolveUrl("~/Login.aspx") %>">Login
        </a>
    </div>
   <script src="js/header.js" type="text/javascript" defer="defer"></script>
</header>


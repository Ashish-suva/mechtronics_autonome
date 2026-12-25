<%@ Control Language="C#" %>

<header class="site-header">
    <div class="header-inner">
        <a class="brand" href="<%= ResolveUrl("~/home.aspx#home") %>" aria-label="CNTD home">
            <span class="brand-mark">C</span>
            <span>CNTD</span>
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
            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#home") %>">Home</a>

            <div class="nav-item">
                <button type="button" class="dropdown-toggle" aria-expanded="false">
                    Products
                </button>

                
            </div>
            <div class="nav-item">
                <button type="button" class="dropdown-toggle" aria-expanded="false">
                    About 
                </button>

                
            </div>


           
            <a class="nav-link" href="<%= ResolveUrl("~/home.aspx#contact") %>">Contact</a>
        </nav>

        <a class="header-action" href="<%= ResolveUrl("~/home.aspx#contact") %>">
            Login
        </a>
    </div>
</header>


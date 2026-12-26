<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="mechtronics.WebForm1" %>

<%@ Register Src="~/Header.ascx" TagName="Header" TagPrefix="uc" %>
<%@ Register Src="~/Footer.ascx" TagName="Footer" TagPrefix="uc" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>CNTD | Engineering and Technology Solutions</title>
    <link href="css/home.css" rel="stylesheet" type="text/css" />
    <script src="<%= ResolveUrl("~/js/home.js") %>"
        type="text/javascript"
        defer="defer"></script>
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="HeaderControl" runat="server" />
        
        <section class="site-slider" id="siteSlider">
            <div class="slide active">
                <img src="<%= ResolveUrl("~/images/slide1.png") %>"
                     alt="Slide one" />

                <div class="slide-content">
                    <p class="eyebrow">Engineering the future</p>
                    <h1>Smart solutions for complex challenges.</h1>
                    <a class="slide-button" href="#products">
                        Explore products
                    </a>
                </div>
            </div>

            <div class="slide">
                <img src="<%= ResolveUrl("~/images/slide2.png") %>"
                     alt="Slide two" />

                <div class="slide-content">
                    <p class="eyebrow">Reliable technology</p>
                    <h1>Performance you can depend on.</h1>
                    <a class="slide-button" href="#contact">
                        Contact us
                    </a>
                </div>
            </div>

            <button type="button"
                    class="slider-control slider-prev"
                    id="sliderPrevious"
                    aria-label="Previous slide">
                &#10094;
            </button>

            <button type="button"
                    class="slider-control slider-next"
                    id="sliderNext"
                    aria-label="Next slide">
                &#10095;
            </button>

            <div class="slider-dots">
                <button type="button"
                        class="slider-dot active"
                        data-slide="0"
                        aria-label="Show slide 1">
                </button>

                <button type="button"
                        class="slider-dot"
                        data-slide="1"
                        aria-label="Show slide 2">
                </button>
            </div>
        </section>

        <main>


 




            <section class="products-section" id="products">
                <div class="products-intro">
                    <h2>Products</h2>
                    <p>
                        With a full range of products that meet international certification
            standards and systems, it is flexibly adaptable to various complex
            scenarios.
                    </p>

                    <a class="products-button" href="#products">All Products
                    </a>
                </div>

                <a class="product-item" href="#products">
                    <span class="product-number">01</span>
                    <h3>Limit switch</h3>
                    <img src="<%= ResolveUrl("~/images/limit.png") %>"
                        alt="Limit switch" />
                </a>

                <a class="product-item" href="#products">
                    <span class="product-number">02</span>
                    <h3>Sensor</h3>
                    <img src="<%= ResolveUrl("~/images/sensor.png") %>"
                        alt="Sensor" />
                </a>

                <a class="product-item" href="#products">
                    <span class="product-number">03</span>
                    <h3>Push-button<br />
                        switch</h3>
                    <img src="<%= ResolveUrl("~/images/switch.png") %>"
                        alt="Push-button switch" />
                </a>

                <a class="product-item" href="#products">
                    <span class="product-number">04</span>
                    <h3>Intelligent<br />
                        Instrument</h3>
                    <img src="<%= ResolveUrl("~/images/controller.png") %>"
                        alt="Intelligent instrument" />
                </a>
            </section>






            <section class="section" id="contact">
                <div class="section-inner">
                    <div class="section-heading">
                        <p class="eyebrow">Start a conversation</p>
                        <h2>Let’s discuss your next project</h2>
                        <p>
                            Add your contact form, address, telephone number, and business email
                            address here.
                        </p>
                    </div>
                </div>
            </section>


        </main>

        <uc:Footer ID="FooterControl" runat="server" />
    </form>
</body>
</html>

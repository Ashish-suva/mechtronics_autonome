<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="mechtronics.about" %>
<%@ Register Src="~/Header.ascx" TagName="Header" TagPrefix="uc" %>
<%@ Register Src="~/Footer.ascx" TagName="Footer" TagPrefix="uc" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>About Mechatronics Autonome</title>

    <link href="css/about.css" rel="stylesheet" type="text/css" />
    <link href="css/home.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="HeaderControl" runat="server" />

        <main>
            <section class="about-hero">
                <div class="about-hero-inner">
                    <p class="eyebrow">About us</p>
                    <h1>About Mechatronics Autonome</h1>
                    <p>
                        Empowering Industries Through Smart Automation.
                    </p>
                </div>
            </section>

            <section class="about-page-section">
                <div class="about-page-inner">
                    <div class="about-page-content">
                        <p class="eyebrow">Who we are</p>

                        <h2>Welcome to Mechatronics Autonome</h2>

                        <p class="about-introduction">
                            Welcome to Mechatronics Autonome – Empowering Industries
                            Through Smart Automation.
                        </p>

                        <p>
                            Mechatronics Autonome is an industrial automation equipment
                            marketplace focused on providing a digital platform to
                            explore and manage a wide range of industrial automation
                            and mechatronics products.
                        </p>

                        <p>
                            Our platform brings together essential industrial equipment
                            such as PLC Controllers, Sensors, Motors, Robotics,
                            Electrical Components, and Automation Accessories.
                        </p>

                        <p>
                            We aim to simplify industrial product discovery through
                            an organized, user-friendly, and technology-driven platform.
                        </p>
                    </div>

                    <aside class="about-page-sidebar">
                        <div class="about-info-card">
                            <h3>Our Mission</h3>
                            <p>
                                To make industrial automation and mechatronics products
                                accessible through a reliable and user-friendly digital
                                marketplace.
                            </p>
                        </div>

                        <div class="about-info-card">
                            <h3>Our Vision</h3>
                            <p>
                                To support the growth of smart industries by promoting
                                innovation, automation, and advanced technology.
                            </p>
                        </div>
                    </aside>
                </div>
            </section>

            <section class="values-section">
                <div class="values-inner">
                    <div class="section-heading">
                        <p class="eyebrow">What guides us</p>
                        <h2>Our Core Values</h2>
                    </div>

                    <div class="values-grid">
                        <div class="value-card">
                            <span class="value-number">01</span>
                            <h3>Innovation</h3>
                        </div>

                        <div class="value-card">
                            <span class="value-number">02</span>
                            <h3>Quality</h3>
                        </div>

                        <div class="value-card">
                            <span class="value-number">03</span>
                            <h3>Reliability</h3>
                        </div>

                        <div class="value-card">
                            <span class="value-number">04</span>
                            <h3>Customer Satisfaction</h3>
                        </div>

                        <div class="value-card">
                            <span class="value-number">05</span>
                            <h3>Continuous Improvement</h3>
                        </div>
                    </div>
                </div>
            </section>
        </main>

        <uc:Footer ID="FooterControl" runat="server" />
    </form>
</body>
</html>

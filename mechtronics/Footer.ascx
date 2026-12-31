<%@ Control Language="C#" %>

<style>
    .site-footer {
        background: linear-gradient(135deg, #071a2f, #123e63);
        color: #ffffff;
        padding: 45px 20px 25px;
        font-family: "Trebuchet MS", Arial, sans-serif;
    }

    .footer-inner {
        display: flex;
        flex-wrap: wrap;
        align-items: flex-start;
        justify-content: space-between;
        gap: 35px;
        max-width: 1150px;
        margin: 0 auto;
    }

    .footer-brand {
        color: #35d0ba;
        font-family: Georgia, serif;
        font-size: 30px;
        font-weight: bold;
        letter-spacing: 2px;
        text-transform: uppercase;
    }

    .footer-contact,
    .footer-social {
        min-width: 220px;
    }

    .footer-contact h3,
    .footer-social h3 {
        margin: 0 0 15px;
        color: #ffc857;
        font-size: 19px;
    }

    .footer-contact p {
        margin: 10px 0;
        color: #d8e7f2;
    }

    .footer-contact a,
    .footer-social a {
        color: #ffffff;
        text-decoration: none;
        transition: color 0.3s ease;
    }

    .footer-contact a:hover,
    .footer-social a:hover {
        color: #35d0ba;
    }

    .footer-social a {
        display: block;
        margin: 10px 0;
        font-size: 16px;
    }

    .footer-social span {
        display: inline-block;
        width: 28px;
        margin-right: 8px;
        color: #35d0ba;
        font-size: 22px;
        font-weight: bold;
        text-align: center;
        vertical-align: middle;
    }

    .footer-copyright {
        flex-basis: 100%;
        margin: 20px 0 0;
        padding-top: 20px;
        border-top: 1px solid rgba(255, 255, 255, 0.2);
        color: #b8ccda;
        text-align: center;
    }

    @media (max-width: 650px) {
        .footer-inner {
            display: block;
            text-align: center;
        }

        .footer-brand,
        .footer-contact,
        .footer-social {
            display: block;
            margin-bottom: 25px;
        }
    }
</style>

<footer class="site-footer">
    <div class="footer-inner">
        <div class="footer-brand">Mechtronics <br/>Autonome</div>

        <div class="footer-contact">
            <h3>Contact Us</h3>

            <p>
                <strong>Email:</strong>
                <a href="mailto:info@mechtronicsautonome.com">
                    info@mechtronicsautonome.com
                </a>
            </p>

            <p>
                <strong>Phone:</strong>
                <a href="tel:+1234567890">+1 234 567 890</a>
            </p>

            <p>
                <strong>Address:</strong>
                <a href="https://www.google.com/maps/search/?api=1&query=Mechtronics+Autonome" target="_blank" rel="noopener noreferrer">
                    View us on Google Maps
                </a>
            </p>
        </div>

        <div class="footer-social">
            <h3>Find Us</h3>

            <a href="https://www.instagram.com/" target="_blank" rel="noopener noreferrer" aria-label="Visit Mechtronics Autonome on Instagram">
                <span aria-hidden="true">◎</span>Instagram
            </a>

            <a href="https://wa.me/1234567890" target="_blank" rel="noopener noreferrer" aria-label="Contact Mechtronics Autonome on WhatsApp">
                <span aria-hidden="true">◉</span>WhatsApp
            </a>

            <a href="https://www.facebook.com/" target="_blank" rel="noopener noreferrer" aria-label="Visit Mechtronics Autonome on Facebook">
                <span aria-hidden="true">f</span>Facebook
            </a>
        </div>

        <p class="footer-copyright">
            &copy; 2026 Mechtronics Autonome. All rights reserved.
        </p>
    </div>
</footer>
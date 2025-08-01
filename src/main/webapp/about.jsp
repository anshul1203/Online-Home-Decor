<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About us</title>
</head>
<body>
<%@include file = "component/navbar.jsp" %>
<main class="about-main">
        <!-- Hero Section -->
        <section class="about-hero">
            <div class="about-hero-content">
                <h1>About Our Company</h1>
                <p>We are passionate about delivering exceptional solutions that drive innovation and create lasting value for our clients worldwide.</p>
            </div>
        </section>

        <!-- Our Story Section -->
        <section class="about-section">
            <div class="about-container">
                <h2 class="section-title">Our Story</h2>
                <p class="section-subtitle">Founded with a vision to transform businesses through technology and innovation</p>
                
                <div class="about-content">
                    <div class="about-text">
                        <h3>Building the Future Together</h3>
                        <p>Since our founding in 2010, we have been dedicated to pushing the boundaries of what's possible in technology and business solutions. Our journey began with a simple belief: that every business deserves access to world-class technology and expert guidance.</p>
                        <p>Over the years, we've grown from a small startup to a trusted partner for businesses of all sizes. Our commitment to excellence and innovation has helped hundreds of companies achieve their goals and transform their operations.</p>
                        <p>Today, we continue to evolve and adapt, always staying ahead of the curve to provide our clients with the most advanced solutions available.</p>
                    </div>
                    <div class="about-image">
                    <img
						src="Images/shopImage.png"
						alt="Our shop">
                       
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Stats Section -->
        <section class="about-section" style="background-color: #f8f9fa;">
            <div class="about-container">
                <h2 class="section-title">Our Impact</h2>
                <p class="section-subtitle">Numbers that reflect our commitment to excellence and client success</p>
                
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-number">500+</div>
                        <div class="stat-label">Happy Clients</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">1000+</div>
                        <div class="stat-label">Projects Completed</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">50+</div>
                        <div class="stat-label">Team Members</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">15+</div>
                        <div class="stat-label">Years Experience</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Values Section -->
        <section class="about-section">
            <div class="about-container">
                <h2 class="section-title">Our Values</h2>
                <p class="section-subtitle">The principles that guide everything we do</p>
                
                <div class="values-grid">
                    <div class="value-item">
                        <div class="value-icon">🎯</div>
                        <h3 class="value-title">Excellence</h3>
                        <p class="value-description">We strive for perfection in every project, ensuring the highest quality standards and attention to detail in all our deliverables.</p>
                    </div>
                    <div class="value-item">
                        <div class="value-icon">🚀</div>
                        <h3 class="value-title">Innovation</h3>
                        <p class="value-description">We embrace cutting-edge technologies and creative solutions to solve complex challenges and drive business growth.</p>
                    </div>
                    <div class="value-item">
                        <div class="value-icon">🤝</div>
                        <h3 class="value-title">Partnership</h3>
                        <p class="value-description">We build long-term relationships with our clients, working as true partners to achieve mutual success and growth.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Mission Section -->
        <section class="about-section" style="background-color: #f8f9fa;">
            <div class="about-container">
                <div class="about-content">
                    <div class="about-image">
                        <div class="about-image-placeholder">
                            Mission Image
                        </div>
                    </div>
                    <div class="about-text">
                        <h3>Our Mission</h3>
                        <p>To empower businesses with innovative technology solutions that drive growth, efficiency, and success. We believe in the transformative power of technology and its ability to create positive change in organizations of all sizes.</p>
                        <p>Our mission extends beyond just delivering services – we aim to be catalysts for digital transformation, helping our clients navigate the ever-evolving landscape of modern business.</p>
                        <p>We are committed to maintaining the highest standards of quality, integrity, and customer satisfaction in everything we do.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- CTA Section -->
        <section class="cta-section">
            <div class="about-container">
                <h2 class="cta-title">Ready to Work Together?</h2>
                <p class="cta-description">Let's discuss how we can help your business achieve its goals with our expertise and innovative solutions.</p>
                <a href="#" class="cta-button">Get In Touch</a>
            </div>
        </section>
    </main>
<%@include file = "component/footer.jsp"%>

</body>
</html>
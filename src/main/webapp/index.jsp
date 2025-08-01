<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Vibes</title>

<link rel="stylesheet" href="component/style.css" />

</head>
<body>
	<%@include file="component/navbar.jsp"%>

	<!-- Add this content between navbar and footer in your index.jsp -->

	<!-- Hero Section -->
	<section class="hero">
		<div class="hero-container">
			<div class="hero-content">
				<h1 class="hero-title">Transform Your Space Into Something
					Beautiful</h1>
				<p class="hero-subtitle">Discover premium home decor solutions
					that reflect your unique style and personality</p>
				<div class="hero-buttons">
					<a href="viewProduct.jsp" class="btn btn-primary">Shop Now</a> <a href="#"
						class="btn btn-secondary">View Gallery</a>
				</div>
			</div>
			<div class="hero-image">
				<img
					src="Images/beautiful home interior.png"
					alt="Beautiful Home Interior">
			</div>
		</div>
	</section>

	<!-- Features Section -->
	<section class="features">
		<div class="features-container">
			<h2 class="section-title">Why Choose Home Vibes?</h2>
			<div class="features-grid">
				<div class="feature-card">
					<div class="feature-icon">
						<img
							src="Images/premium quality.png"
							alt="Quality">
					</div>
					<h3 class="feature-title">Premium Quality</h3>
					<p class="feature-description">Handpicked products made from
						the finest materials for lasting beauty</p>
				</div>
				<div class="feature-card">
					<div class="feature-icon">
						<img
							src="Images/designExpert.png"
							alt="Design">
					</div>
					<h3 class="feature-title">Expert Design</h3>
					<p class="feature-description">Professional interior designers
						to help create your perfect space</p>
				</div>
				<div class="feature-card">
					<div class="feature-icon">
						<img
							src="Images/fast delivery.png"
							alt="Delivery">
					</div>
					<h3 class="feature-title">Fast Delivery</h3>
					<p class="feature-description">Quick and secure delivery right
						to your doorstep nationwide</p>
				</div>
			</div>
		</div>
	</section>

	<!-- Popular Categories -->
	<section class="categories">
		<div class="categories-container">
			<h2 class="section-title">Popular Categories</h2>
			<div class="categories-grid">
				<div class="category-card">
					<img
						src="Images/LIVINGroom.png"
						alt="Living Room">
					<div class="category-overlay">
						<h3 class="category-title">Living Room</h3>
						<p class="category-subtitle">Comfort meets style</p>
					</div>
				</div>
				<div class="category-card">
					<img
						src="Images/bedroom.png"
						alt="Bedroom">
					<div class="category-overlay">
						<h3 class="category-title">Bedroom</h3>
						<p class="category-subtitle">Your peaceful retreat</p>
					</div>
				</div>
				<div class="category-card">
					<img
						src="Images/kitchen.png"
						alt="Kitchen">
					<div class="category-overlay">
						<h3 class="category-title">Kitchen</h3>
						<p class="category-subtitle">Heart of your home</p>
					</div>
				</div>
				<div class="category-card">
					<img
						src="Images/bathroom.png"
						alt="Bathroom">
					<div class="category-overlay">
						<h3 class="category-title">Bathroom</h3>
						<p class="category-subtitle">Luxury & relaxation</p>
					</div>
				</div>
			</div>
		</div>
	</section>

	<%@include file="component/footer.jsp"%>
</body>
</html>
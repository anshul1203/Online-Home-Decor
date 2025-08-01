<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="com.yash.HomeVibes.entity.user"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Decoration System</title>
<link rel="stylesheet" href="component/style.css">
</head>
<body>

	<%
	user u = (user) session.getAttribute("user");
	String currentPage = request.getRequestURI();
	boolean isProductPage = currentPage != null && currentPage.contains("viewProduct.jsp");
	%>
	<nav class="navbar">
		<div class="nav-container">
			<div class="nav-logo">
				<h2>HomeVibe</h2>
			</div>

			<!-- Main navigation items -->
			<ul class="nav-menu">
				<li class="nav-item">
					<%
					// Check if user is admin and redirect to appropriate home page
					if (u != null && "admin".equalsIgnoreCase(u.getRole())) {
					%> <a href="adminHome.jsp" class="nav-link">Home</a> <%
 } else {
 %> <a href="index.jsp" class="nav-link">Home</a> <%
 }
 %>
				</li>
				<li class="nav-item">
					<%
					// Check if user is admin and redirect to appropriate products page
					if (u != null && "admin".equalsIgnoreCase(u.getRole())) {
					%> <a href="adminProductView.jsp" class="nav-link">Products</a> <%
 } else {
 %> <a href="viewProduct.jsp" class="nav-link">Products</a> <%
 }
 %>
				</li>

				<%
				// Only show Categories dropdown for non-admin users
				if (u == null || !"admin".equalsIgnoreCase(u.getRole())) {
				%>
				<li class="nav-item dropdown"><a href="#"
					class="nav-link dropdown-toggle"> Categories <svg
							class="dropdown-arrow" width="12" height="12" viewBox="0 0 24 24"
							fill="none" stroke="currentColor" stroke-width="2">
				<polyline points="6,9 12,15 18,9"></polyline>
			</svg>
				</a>
					<ul class="dropdown-menu">
						<li><a href="furniture.jsp" class="dropdown-link"> <i
								class="fas fa-couch"></i>Furniture
						</a></li>
						<li><a href="lighting.jsp" class="dropdown-link"> <i
								class="fas fa-lightbulb"></i>Lighting
						</a></li>
						<li><a href="rugs.jsp" class="dropdown-link"> <i
								class="fas fa-th-large"></i>Rugs
						</a></li>
						<li><a href="wallDecor.jsp" class="dropdown-link"> <i
								class="fas fa-image"></i>Wall Decor
						</a></li>
					</ul></li>
				<%
				}
				%>

				<li class="nav-item"><a href="about.jsp" class="nav-link">About</a>
				</li>
				<%
				// Only show cart for users with "user" role
				if (u != null && "user".equalsIgnoreCase(u.getRole())) {
				%>
				<li class="nav-item"><a href="cart.jsp"
					class="nav-link cart-link"> <svg class="cart-icon" width="20"
							height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
							stroke-width="2">
				<circle cx="9" cy="21" r="1"></circle>
				<circle cx="20" cy="21" r="1"></circle>
				<path d="m1 1 4 4 13 2v4l-13 2-4-4"></path>
				<path d="M5.7 5.7 21 8v13H9l-4-4V5.7z"></path>
				<path d="m5 7 4 14h12"></path>
			</svg> <span class="cart-text">Cart</span> <span class="cart-count"
						id="cartCount">0</span>
				</a></li>
				<%
				}
				%>
			</ul>

			<!-- Search Bar (only show on product pages for users) -->
			<%
			if (isProductPage && u != null && "user".equalsIgnoreCase(u.getRole())) {
			%>
			<div class="nav-search">
				<div class="search-container">
					<input type="text" id="productSearch"
						placeholder="Search products..." class="search-input">
					<button type="button" class="search-btn" onclick="searchProducts()">
						<svg width="16" height="16" viewBox="0 0 24 24" fill="none"
							stroke="currentColor" stroke-width="2">
<circle cx="11" cy="11" r="8"></circle>
<path d="21 21l-4.35-4.35"></path>
</svg>
					</button>
					<button type="button" class="clear-btn" onclick="clearSearch()"
						id="clearSearchBtn" style="display: none;">
						<svg width="14" height="14" viewBox="0 0 24 24" fill="none"
							stroke="currentColor" stroke-width="2">
<line x1="18" y1="6" x2="6" y2="18"></line>
<line x1="6" y1="6" x2="18" y2="18"></line>
</svg>
					</button>
				</div>
			</div>
			<%
			}
			%>

			<!-- Auth buttons -->
			<%
			if (u == null) {
			%>
			<div class="nav-auth">
				<a href="login.jsp" class="nav-btn login-btn">Login</a> <a
					href="register.jsp" class="nav-btn signup-btn">Sign Up</a>
			</div>
			<%
			} else {
			%>
			<div class="nav-auth">
				<a href="" class="nav-btn login-btn"><%=u.getRole()%></a> <a
					href="logout" class="nav-btn signup-btn">LogOut</a>
			</div>
			<%
			}
			%>

			<!-- Hamburger menu -->
			<div class="hamburger">
				<span class="bar"></span> <span class="bar"></span> <span
					class="bar"></span>
			</div>
		</div>
	</nav>

	<!-- Updated Navbar Styles -->
	<style>
/* Main Navbar Container */
.nav-container {
	display: flex;
	justify-content: space-between;
	align-items: center;
	max-width: 1200px;
	margin: 0 auto;
	padding: 0 20px;
	height: 70px;
}

/* Logo */
.nav-logo h2 {
	color: white;
	margin: 0;
	font-size: 24px;
	font-weight: bold;
}

/* Main Navigation Menu - Centered */
.nav-menu {
	display: flex;
	list-style: none;
	margin: 0;
	padding: 0;
	align-items: center;
	justify-content: center;
	flex: 1; /* This makes it take available space and center */
	gap: 30px; /* Space between menu items */
}

.nav-item {
	margin: 0;
	position: relative;
}

.nav-link {
	color: white;
	text-decoration: none;
	font-weight: 500;
	font-size: 16px;
	padding: 10px 15px;
	border-radius: 5px;
	transition: all 0.3s ease;
	display: flex;
	align-items: center;
	gap: 8px;
}

.nav-link:hover {
	background-color: rgba(255, 255, 255, 0.1);
	transform: translateY(-1px);
}

/* Dropdown Styles */
.dropdown {
	position: relative;
}

.dropdown-toggle {
	cursor: pointer;
	position: relative;
}

.dropdown-arrow {
	transition: transform 0.3s ease;
	margin-left: 5px;
}

.dropdown:hover .dropdown-arrow {
	transform: rotate(180deg);
}

.dropdown-menu {
	position: absolute;
	top: 100%;
	left: 0;
	background: white;
	min-width: 200px;
	border-radius: 8px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
	opacity: 0;
	visibility: hidden;
	transform: translateY(-10px);
	transition: all 0.3s ease;
	z-index: 1000;
	list-style: none;
	padding: 8px 0;
	margin: 0;
	border: 1px solid rgba(0, 0, 0, 0.1);
}

.dropdown:hover .dropdown-menu {
	opacity: 1;
	visibility: visible;
	transform: translateY(0);
}

.dropdown-menu li {
	margin: 0;
}

.dropdown-link {
	display: flex !important;
	align-items: center;
	gap: 10px;
	padding: 12px 20px;
	color: #2c3e50;
	text-decoration: none;
	font-size: 14px;
	font-weight: 500;
	transition: all 0.3s ease;
	border-radius: 0;
}

.dropdown-link:hover {
	background-color: #f8f9fa;
	color: #e74c3c;
	transform: translateX(5px);
}

.dropdown-link i {
	font-size: 16px;
	width: 18px;
	text-align: center;
}

/* Search Bar Styles */
.nav-search {
	display: flex;
	align-items: center;
	margin: 0 20px;
	flex-shrink: 0;
}

.search-container {
	position: relative;
	display: flex;
	align-items: center;
	background: white;
	border-radius: 25px;
	padding: 8px 15px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	transition: all 0.3s ease;
}

.search-container:focus-within {
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
	transform: translateY(-1px);
}

.search-input {
	border: none;
	outline: none;
	padding: 8px 12px;
	font-size: 14px;
	width: 200px;
	background: transparent;
	color: #2c3e50;
}

.search-input::placeholder {
	color: #7f8c8d;
}

.search-btn, .clear-btn {
	background: none;
	border: none;
	cursor: pointer;
	padding: 5px;
	display: flex;
	align-items: center;
	justify-content: center;
	color: #34495e;
	transition: color 0.3s ease;
}

.search-btn:hover, .clear-btn:hover {
	color: #e74c3c;
}

.clear-btn {
	margin-left: 5px;
}

/* Cart Icon Styles */
.cart-link {
	display: flex !important;
	align-items: center;
	gap: 8px;
	position: relative;
}

.cart-icon {
	color: inherit;
	transition: transform 0.3s ease;
}

.cart-link:hover .cart-icon {
	transform: scale(1.1);
}

.cart-text {
	font-size: 16px;
}

.cart-count {
	background-color: #e74c3c;
	color: white;
	border-radius: 50%;
	padding: 2px 6px;
	font-size: 12px;
	font-weight: bold;
	min-width: 18px;
	height: 18px;
	display: flex;
	align-items: center;
	justify-content: center;
	position: absolute;
	top: -8px;
	right: -8px;
	transform: scale(0);
	transition: transform 0.3s ease;
}

.cart-count.show {
	transform: scale(1);
}

/* Hamburger Menu */
.hamburger {
	display: none;
	flex-direction: column;
	cursor: pointer;
	padding: 5px;
}

.bar {
	width: 25px;
	height: 3px;
	background-color: white;
	margin: 3px 0;
	transition: 0.3s;
}

/* Responsive Design */
@media screen and (max-width: 1024px) {
	.nav-menu {
		gap: 20px;
	}
	.search-input {
		width: 200px;
	}
}

@media screen and (max-width: 768px) {
	.hamburger {
		display: flex;
	}
	.nav-menu {
		position: fixed;
		left: -100%;
		top: 70px;
		flex-direction: column;
		background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
		width: 100%;
		text-align: center;
		transition: 0.3s;
		box-shadow: 0 10px 27px rgba(0, 0, 0, 0.05);
		padding: 20px 0;
		gap: 0;
	}
	.nav-menu.active {
		left: 0;
	}
	.nav-item {
		margin: 10px 0;
	}

	/* Mobile dropdown styles */
	.dropdown-menu {
		position: static;
		opacity: 1;
		visibility: visible;
		transform: none;
		box-shadow: none;
		background: rgba(255, 255, 255, 0.1);
		border: none;
		border-radius: 0;
		margin-top: 10px;
		max-height: 0;
		overflow: hidden;
		transition: max-height 0.3s ease;
	}
	.dropdown:hover .dropdown-menu {
		max-height: 200px;
	}
	.dropdown-link {
		color: white;
		padding: 10px 20px;
	}
	.dropdown-link:hover {
		background-color: rgba(255, 255, 255, 0.1);
		color: #e74c3c;
		transform: none;
	}
	.nav-search {
		display: none;
	}
	.cart-text {
		display: none;
	}
	.cart-count {
		position: static;
		margin-left: 5px;
		transform: scale(1);
	}
	.nav-auth {
		flex-direction: column;
		gap: 5px;
	}
	.nav-btn {
		padding: 6px 12px;
		font-size: 14px;
	}
}

@media screen and (max-width: 480px) {
	.nav-container {
		padding: 0 15px;
	}
	.nav-logo h2 {
		font-size: 20px;
	}
}

/* Search results highlighting */
.search-highlight {
	background-color: #fff3cd !important;
	border: 2px solid #ffc107 !important;
	animation: highlightPulse 2s ease-in-out;
}

@
keyframes highlightPulse { 0%, 100% {
	transform: scale(1);
}

50










%
{
transform : scale(1.02)

}
}
.no-results-message {
	grid-column: 1/-1;
	text-align: center;
	padding: 40px 20px;
	color: #7f8c8d;
	font-size: 18px;
}

.no-results-message h3 {
	color: #34495e;
	margin-bottom: 10px;
}
</style>

	<!-- Search JavaScript -->
	<script>
let searchTimeout;
let allProductCards = [];

// Initialize search functionality when page loads
document.addEventListener('DOMContentLoaded', function() {
    if (document.getElementById('productSearch')) {
        allProductCards = Array.from(document.querySelectorAll('.product-card'));
        
        // Add real-time search
        document.getElementById('productSearch').addEventListener('input', function() {
            clearTimeout(searchTimeout);
            searchTimeout = setTimeout(() => {
                searchProducts();
            }, 300); // Debounce search for better performance
        });
        
        // Add enter key support
        document.getElementById('productSearch').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                searchProducts();
            }
        });
    }
    
    // Initialize cart count
    updateCartCount();
    
    // Hamburger menu toggle
    const hamburger = document.querySelector('.hamburger');
    const navMenu = document.querySelector('.nav-menu');
    
    if (hamburger) {
        hamburger.addEventListener('click', function() {
            hamburger.classList.toggle('active');
            navMenu.classList.toggle('active');
        });
    }
    
    // Close dropdown when clicking outside
    document.addEventListener('click', function(e) {
        const dropdowns = document.querySelectorAll('.dropdown');
        dropdowns.forEach(dropdown => {
            if (!dropdown.contains(e.target)) {
                dropdown.classList.remove('active');
            }
        });
    });
});

function searchProducts() {
    const searchInput = document.getElementById('productSearch');
    const clearBtn = document.getElementById('clearSearchBtn');
    const searchTerm = searchInput.value.toLowerCase().trim();
    
    // Show/hide clear button
    if (searchTerm) {
        clearBtn.style.display = 'flex';
    } else {
        clearBtn.style.display = 'none';
    }
    
    // Remove existing "no results" message
    const existingMessage = document.querySelector('.no-results-message');
    if (existingMessage) {
        existingMessage.remove();
    }
    
    let visibleCount = 0;
    
    allProductCards.forEach(card => {
        // Remove previous highlights
        card.classList.remove('search-highlight');
        
        if (!searchTerm) {
            // Show all products if search is empty
            card.style.display = 'block';
            visibleCount++;
            return;
        }
        
        // Get product details
        const productName = card.querySelector('.product-name').textContent.toLowerCase();
        const productDescription = card.querySelector('.product-description').textContent.toLowerCase();
        const productPrice = card.querySelector('.product-price').textContent.toLowerCase();
        
        // Check if search term matches any product detail
        const isMatch = productName.includes(searchTerm) || 
                       productDescription.includes(searchTerm) || 
                       productPrice.includes(searchTerm);
        
        if (isMatch) {
            card.style.display = 'block';
            card.classList.add('search-highlight');
            visibleCount++;
            
            // Remove highlight after animation
            setTimeout(() => {
                card.classList.remove('search-highlight');
            }, 2000);
        } else {
            card.style.display = 'none';
        }
    });
    
    // Show "no results" message if no products match
    if (visibleCount === 0 && searchTerm) {
        const productsGrid = document.querySelector('.products-grid');
        const noResultsDiv = document.createElement('div');
        noResultsDiv.className = 'no-results-message';
        noResultsDiv.innerHTML = `
            <h3>No products found</h3>
            <p>Try searching with different keywords or <button onclick="clearSearch()" style="color: #e74c3c; background: none; border: none; text-decoration: underline; cursor: pointer;">clear your search</button></p>
        `;
        productsGrid.appendChild(noResultsDiv);
    }
}

function clearSearch() {
    const searchInput = document.getElementById('productSearch');
    const clearBtn = document.getElementById('clearSearchBtn');
    
    searchInput.value = '';
    clearBtn.style.display = 'none';
    
    // Show all products
    allProductCards.forEach(card => {
        card.style.display = 'block';
        card.classList.remove('search-highlight');
    });
    
    // Remove "no results" message
    const existingMessage = document.querySelector('.no-results-message');
    if (existingMessage) {
        existingMessage.remove();
    }
    
    // Focus back to search input
    searchInput.focus();
}

// Cart functionality
function updateCartCount() {
    // You can implement this function to get cart count from your backend
    // For now, it's a placeholder that you can modify based on your cart implementation
    const cartCount = getCartItemCount(); // This function needs to be implemented
    const cartCountElement = document.getElementById('cartCount');
    
    if (cartCount > 0) {
        cartCountElement.textContent = cartCount;
        cartCountElement.classList.add('show');
    } else {
        cartCountElement.classList.remove('show');
    }
}

function getCartItemCount() {
    // Placeholder function - implement based on your cart logic
    // This could fetch from session, localStorage, or make an AJAX call to server
    return 0; // Return actual cart count
}

// Call updateCartCount when items are added/removed from cart
function addToCart(productId) {
    // Your add to cart logic here
    // Then update the count
    updateCartCount();
}

function removeFromCart(productId) {
    // Your remove from cart logic here
    // Then update the count
    updateCartCount();
}
</script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"
	import="com.yash.HomeVibes.util.dbconnect,com.yash.HomeVibes.entity.user, com.yash.HomeVibes.entity.Product, com.yash.HomeVibes.daoImpl.productDaoImpl, com.yash.HomeVibes.daoImpl.cartDaoImpl, java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Home Vibes - Wall Decor</title>
<style>
/* Products Grid Container */
.products-grid {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 20px;
	max-width: 1200px;
	margin: 0 auto;
	padding: 20px 0;
	min-height: 400px; /* Ensure minimum height for search results */
}

/* Product Card Styles */
.product-card {
	background: white;
	border-radius: 10px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	overflow: hidden;
	width: 100%;
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.product-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.product-image {
	width: 100%;
	height: 280px;
	object-fit: cover;
	border-bottom: 1px solid #eee;
}

.product-info {
	padding: 25px;
}

.product-name {
	font-size: 20px;
	font-weight: bold;
	color: #2c3e50;
	margin-bottom: 10px;
	line-height: 1.3;
}

.product-price {
	font-size: 24px;
	font-weight: bold;
	color: #e74c3c;
	margin-bottom: 15px;
}

.product-quantity {
	font-size: 16px;
	color: #7f8c8d;
	margin-bottom: 15px;
}

.product-description {
	font-size: 14px;
	color: #5d6d7e;
	line-height: 1.6;
	margin-bottom: 25px;
	max-height: 80px;
	overflow: hidden;
	text-overflow: ellipsis;
}

.product-actions {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 15px;
}

.quantity-controls {
	display: flex;
	align-items: center;
	gap: 10px;
}

.quantity-btn {
	background-color: #34495e;
	color: white;
	border: none;
	width: 35px;
	height: 35px;
	border-radius: 50%;
	font-size: 18px;
	cursor: pointer;
	display: flex;
	align-items: center;
	justify-content: center;
	transition: all 0.3s ease;
}

.quantity-btn:hover {
	background-color: #2c3e50;
	transform: scale(1.1);
}

.quantity-btn:disabled {
	background-color: #bdc3c7;
	cursor: not-allowed;
	transform: none;
}

.quantity-display {
	font-size: 16px;
	font-weight: bold;
	color: #2c3e50;
	min-width: 30px;
	text-align: center;
}

.add-to-cart-btn {
	background-color: #e74c3c;
	color: white;
	border: none;
	padding: 12px 20px;
	border-radius: 25px;
	font-size: 16px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
	flex: 1;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.add-to-cart-btn:hover {
	background-color: #c0392b;
	transform: translateY(-2px);
}

.add-to-cart-btn:active {
	transform: translateY(0);
}

/* Already added button styles */
.already-added-btn {
	background-color: #27ae60;
	color: white;
	border: none;
	padding: 12px 20px;
	border-radius: 25px;
	font-size: 16px;
	font-weight: 600;
	cursor: default;
	flex: 1;
	text-transform: uppercase;
	letter-spacing: 0.5px;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
}

.already-added-btn:before {
	content: "✓";
	font-size: 18px;
}

/* Remove from cart button styles */
.remove-from-cart-btn {
	background-color: #e74c3c;
	color: white;
	border: none;
	padding: 12px 20px;
	border-radius: 25px;
	font-size: 14px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
	text-transform: uppercase;
	letter-spacing: 0.5px;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 5px;
	min-width: 120px;
}

.remove-from-cart-btn:hover {
	background-color: #c0392b;
	transform: translateY(-2px);
}

.remove-from-cart-btn:active {
	transform: translateY(0);
}

.remove-from-cart-btn:before {
	content: "×";
	font-size: 18px;
	font-weight: bold;
}

/* Cart actions container for already added products */
.cart-actions {
	display: flex;
	flex-direction: column; /* Changed from default (row) to column */
	gap: 10px;
	width: 100%;
}

.cart-actions .already-added-btn {
	flex: none; /* Changed from flex: 2 to flex: none */
	width: 100%; /* Ensure full width */
}

.cart-actions .remove-from-cart-btn {
	flex: none; /* Changed from flex: 1 to flex: none */
	width: 100%; /* Ensure full width */
}

/* Stock indicator */
.stock-indicator {
	display: inline-block;
	padding: 4px 8px;
	border-radius: 12px;
	font-size: 12px;
	font-weight: bold;
	text-transform: uppercase;
	margin-left: 10px;
}

.in-stock {
	background-color: #d5f4e6;
	color: #27ae60;
}

.low-stock {
	background-color: #fdf2e9;
	color: #e67e22;
}

.out-of-stock {
	background-color: #fadbd8;
	color: #e74c3c;
}

/* Error page styles */
.error-container {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	min-height: 60vh;
	text-align: center;
	color: #2c3e50;
}

.error-code {
	font-size: 120px;
	font-weight: bold;
	color: #e74c3c;
	margin: 0;
	text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
}

.error-message {
	font-size: 24px;
	margin: 20px 0;
	color: #34495e;
}

.error-description {
	font-size: 16px;
	color: #7f8c8d;
	margin-bottom: 30px;
}

.back-home-btn {
	background-color: #3498db;
	color: white;
	padding: 12px 30px;
	text-decoration: none;
	border-radius: 25px;
	font-size: 16px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.back-home-btn:hover {
	background-color: #2980b9;
	transform: translateY(-2px);
}

/* Search-related styles */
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
transform
:
scale(
1.02
);
}
}
.no-results-message {
	grid-column: 1/-1;
	text-align: center;
	padding: 40px 20px;
	color: #7f8c8d;
	font-size: 18px;
	background: #f8f9fa;
	border-radius: 10px;
	border: 2px dashed #dee2e6;
}

.no-results-message h3 {
	color: #34495e;
	margin-bottom: 10px;
	font-size: 24px;
}

.no-results-message svg {
	width: 60px;
	height: 60px;
	margin-bottom: 20px;
	opacity: 0.5;
}

/* Search results counter */
.search-results-info {
	text-align: center;
	margin-bottom: 20px;
	color: #7f8c8d;
	font-style: italic;
}

/* Responsive Design */
@media screen and (max-width: 1024px) {
	.products-grid {
		grid-template-columns: repeat(3, 1fr);
		gap: 15px;
	}
}

@media screen and (max-width: 768px) {
	.products-grid {
		grid-template-columns: repeat(2, 1fr);
		gap: 15px;
	}
	.product-actions {
		flex-direction: column;
		gap: 15px;
	}
	.quantity-controls {
		justify-content: center;
	}
	.add-to-cart-btn {
		width: 100%;
	}
	.cart-actions {
		flex-direction: column;
		gap: 10px;
	}
	.cart-actions .already-added-btn, .cart-actions .remove-from-cart-btn {
		width: 100%;
		flex: none;
	}
	.error-code {
		font-size: 80px;
	}
	.error-message {
		font-size: 20px;
	}
}

@media screen and (max-width: 480px) {
	.products-grid {
		grid-template-columns: 1fr;
		gap: 15px;
	}
	.product-info {
		padding: 15px;
	}
	.product-name {
		font-size: 18px;
	}
	.product-price {
		font-size: 20px;
	}
	.error-code {
		font-size: 60px;
	}
	.error-message {
		font-size: 18px;
	}
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>
	<br>
	<br>

	<%
	String itemAddMsg = (String) session.getAttribute("ItemAddMsg");
	if (itemAddMsg != null) {
	%>
	<%=itemAddMsg%>
	<%
	session.removeAttribute("ItemAddMsg");
	}
	%>

	<!-- Search Results Info -->
	<div id="searchResultsInfo" class="search-results-info"
		style="display: none;"></div>

	<!-- Products Grid Container -->
	<div class="products-grid" id="productsGrid">
		<%
		// Get user object from session
		user i = (user) session.getAttribute("user");

		// Initialize DAOs
		productDaoImpl idi = new productDaoImpl(dbconnect.getConn());
		cartDaoImpl cartDao = new cartDaoImpl(dbconnect.getConn());

		// Get all products
		List<Product> product = idi.getWallDecorProducts();

		for (Product p : product) {
			// Check if this product is already in cart for this user
			boolean isInCart = false;
			if (i != null) {
				// Convert String quantity to int if needed, or pass appropriate parameters
				// Assuming isProductInCart expects (userId, productId, quantity as int)
				// If your method signature is different, adjust accordingly
				isInCart = cartDao.isProductInCart(i.getId(), p.getIdproducts(), 1);
			}
		%>
		<div class="product-card" data-product-id="<%=p.getIdproducts()%>">
			<img src="image?id=<%=p.getIdproducts()%>"
				alt="<%=p.getProduct_name()%>" class="product-image">
			<div class="product-info">
				<h3 class="product-name"><%=p.getProduct_name()%></h3>
				<div class="product-price">
					₹<%=p.getPrice()%></div>
				<div class="product-description"><%=p.getDescription()%></div>
				<div class="product-actions">
					<%
					if (!isInCart) {
					%>
					<!-- Show quantity controls and add to cart button if not in cart -->
					<div class="quantity-controls">
						<button class="quantity-btn decrease-btn" type="button">-</button>
						<span class="quantity-display">1</span>
						<button class="quantity-btn increase-btn" type="button">+</button>
					</div>
					<form action="addToCart" method="post" class="add-to-cart-form">
						<input type="hidden" name="productid"
							value="<%=p.getIdproducts()%>"> <input type="hidden"
							name="userid" value="<%=i != null ? i.getId() : ""%>"> <input
							type="hidden" name="quantity" value="1" class="hidden-quantity">
						<button type="submit" class="add-to-cart-btn">Add to Cart</button>
					</form>
					<%
					} else {
					%>
					<!-- Show already added and remove buttons if product is in cart -->
					<div class="cart-actions">
						<button class="already-added-btn" type="button" disabled>
							Already Added</button>
						<form action="${pageContext.request.contextPath}/removeFromCart"
							method="post" style="flex: 1;">
							<input type="hidden" name="productid"
								value="<%=p.getIdproducts()%>"> <input type="hidden"
								name="userid" value="<%=i != null ? i.getId() : ""%>">
							<button type="submit" class="remove-from-cart-btn">Remove</button>
						</form>
					</div>
					<%
					}
					%>
				</div>
			</div>
		</div>
		<%
		}
		%>
	</div>

	<script>
function getCardAndFormFromButton(button) {
    const card = button.closest('.product-card');
    const form = card.querySelector('form.add-to-cart-form');
    return { card, form };
}

function increaseQuantity(button) {
    const controls = button.closest('.quantity-controls');
    const display = controls.querySelector('.quantity-display');
    let value = parseInt(display.textContent);
    if (value < 15) {
        value++;
        display.textContent = value;
    }
    updateButtonStates(controls, value);

    // Update hidden input in the same card/form
    const { form } = getCardAndFormFromButton(button);
    if (form) form.querySelector('.hidden-quantity').value = value;
}

function decreaseQuantity(button) {
    const controls = button.closest('.quantity-controls');
    const display = controls.querySelector('.quantity-display');
    let value = parseInt(display.textContent);
    if (value > 1) {
        value--;
        display.textContent = value;
    }
    updateButtonStates(controls, value);

    // Update hidden input in the same card/form
    const { form } = getCardAndFormFromButton(button);
    if (form) form.querySelector('.hidden-quantity').value = value;
}

function updateButtonStates(controls, currentValue) {
    const decreaseBtn = controls.querySelector('.decrease-btn');
    const increaseBtn = controls.querySelector('.increase-btn');
    decreaseBtn.disabled = currentValue <= 1;
    increaseBtn.disabled = currentValue >= 15;
}

// Add confirmation for remove button
document.addEventListener('DOMContentLoaded', function() {
    // Set up event listeners for quantity buttons (only for products not in cart)
    document.querySelectorAll('.increase-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            increaseQuantity(this);
        });
    });
    document.querySelectorAll('.decrease-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            decreaseQuantity(this);
        });
    });
    
    // Add confirmation for remove from cart buttons
    document.querySelectorAll('.remove-from-cart-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            const productName = this.closest('.product-card').querySelector('.product-name').textContent;
            const confirmed = confirm(`Are you sure you want to remove "${productName}" from your cart?`);
            if (!confirmed) {
                e.preventDefault();
                return false;
            }
        });
    });
    
    // Initialize button states and hidden quantity input (only for products not in cart)
    document.querySelectorAll('.quantity-controls').forEach(controls => {
        const display = controls.querySelector('.quantity-display');
        const initialValue = parseInt(display.textContent);
        updateButtonStates(controls, initialValue);

        // Set initial hidden quantity value for each product card/form
        const card = controls.closest('.product-card');
        const form = card.querySelector('form.add-to-cart-form');
        if (form) form.querySelector('.hidden-quantity').value = initialValue;
    });
});
</script>

	<%@include file="component/footer.jsp"%>
</body>
</html>
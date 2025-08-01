<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.yash.HomeVibes.entity.Product"%>
<%@ page import="com.yash.HomeVibes.daoImpl.cartDaoImpl"%>
<%@ page import="com.yash.HomeVibes.util.dbconnect"%>
<%@ page import="com.yash.HomeVibes.entity.user"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HomeVibes - cart</title>
<style>
/* Cart Container */
.cart-container {
	max-width: 1200px;
	margin: 20px auto;
	padding: 0 20px;
	min-height: 60vh;
}

/* Cart Header */
.cart-header {
	text-align: center;
	margin-bottom: 30px;
	padding: 20px 0;
	border-bottom: 2px solid #f8f9fa;
}

.cart-header h1 {
	color: #2c3e50;
	margin-bottom: 10px;
	font-size: 2.5rem;
	font-weight: 700;
}

.cart-subtitle {
	color: #7f8c8d;
	font-size: 1.1rem;
}

/* Cart Content Layout */
.cart-content {
	display: grid;
	grid-template-columns: 2fr 1fr;
	gap: 30px;
	align-items: start;
}

/* Cart Items Section */
.cart-items-section {
	background: white;
	padding: 25px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.cart-items-header {
	margin-bottom: 25px;
	padding-bottom: 15px;
	border-bottom: 2px solid #f8f9fa;
}

.cart-items-header h3 {
	color: #2c3e50;
	font-size: 1.5rem;
	font-weight: 600;
}

/* Individual Cart Item */
.cart-item {
	display: grid;
	grid-template-columns: 120px 1fr auto auto auto;
	gap: 20px;
	align-items: center;
	padding: 20px 0;
	border-bottom: 1px solid #ecf0f1;
}

.cart-item:last-child {
	border-bottom: none;
}

.item-image img {
	width: 120px;
	height: 100px;
	object-fit: cover;
	border-radius: 8px;
	border: 1px solid #dee2e6;
}

.item-details h4 {
	color: #2c3e50;
	margin-bottom: 8px;
	font-size: 1.2rem;
	font-weight: 600;
}

.item-description {
	color: #7f8c8d;
	font-size: 0.9rem;
	margin-bottom: 5px;
}

.item-category {
	color: #95a5a6;
	font-size: 0.85rem;
	font-style: italic;
}

/* Quantity Section */
.item-quantity {
	text-align: center;
}

.item-quantity label {
	display: block;
	color: #2c3e50;
	font-size: 0.9rem;
	margin-bottom: 8px;
	font-weight: 500;
}

.quantity-form select {
	padding: 8px 12px;
	border: 2px solid #e9ecef;
	border-radius: 6px;
	background: white;
	color: #2c3e50;
	font-size: 1rem;
	cursor: pointer;
	transition: border-color 0.3s ease;
}

.quantity-form select:focus {
	outline: none;
	border-color: #667eea;
	box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

/* Price Section */
.item-price {
	text-align: center;
}

.item-price .price {
	font-size: 1.3rem;
	font-weight: 700;
	color: #e74c3c;
}

/* Item Actions */
.item-actions {
	text-align: center;
}

.remove-btn {
	background: #e74c3c;
	color: white;
	border: none;
	padding: 8px 16px;
	border-radius: 6px;
	cursor: pointer;
	font-size: 0.9rem;
	font-weight: 500;
	transition: all 0.3s ease;
}

.remove-btn:hover {
	background: #c0392b;
	transform: translateY(-1px);
}

/* Continue Shopping */
.continue-shopping {
	margin-top: 25px;
	padding-top: 20px;
	border-top: 1px solid #ecf0f1;
}

.continue-btn {
	color: #667eea;
	text-decoration: none;
	font-weight: 500;
	display: inline-flex;
	align-items: center;
	padding: 10px 0;
	transition: color 0.3s ease;
}

.continue-btn:hover {
	color: #5a67d8;
}

/* Cart Summary Section */
.cart-summary-section {
	display: flex;
	flex-direction: column;
	gap: 20px;
}

.cart-summary {
	background: white;
	padding: 25px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	position: sticky;
	top: 20px;
}

.cart-summary h3 {
	color: #2c3e50;
	margin-bottom: 20px;
	font-size: 1.4rem;
	font-weight: 600;
	text-align: center;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	margin-bottom: 12px;
	font-size: 1rem;
}

.summary-row.discount {
	color: #27ae60;
	font-weight: 500;
}

.discount-amount {
	color: #27ae60 !important;
}

.summary-divider {
	border: none;
	border-top: 2px solid #ecf0f1;
	margin: 20px 0;
}

.summary-row.total {
	font-size: 1.2rem;
	font-weight: 700;
	color: #2c3e50;
	padding-top: 15px;
}

.total-amount {
	color: #e74c3c !important;
	font-size: 1.4rem;
}

/* Promo Code Section */
.promo-section {
	margin: 25px 0;
	padding: 20px;
	background: #f8f9fa;
	border-radius: 8px;
}

.promo-section h4 {
	color: #2c3e50;
	margin-bottom: 15px;
	font-size: 1.1rem;
}

.promo-input-group {
	display: flex;
	gap: 10px;
}

.promo-input {
	flex: 1;
	padding: 10px 12px;
	border: 2px solid #e9ecef;
	border-radius: 6px;
	font-size: 1rem;
}

.promo-input:focus {
	outline: none;
	border-color: #667eea;
}

.apply-btn {
	background: #667eea;
	color: white;
	border: none;
	padding: 10px 20px;
	border-radius: 6px;
	cursor: pointer;
	font-weight: 500;
	transition: background 0.3s ease;
}

.apply-btn:hover {
	background: #5a67d8;
}

/* Checkout Button */
.checkout-btn {
	width: 100%;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	border: none;
	padding: 15px 25px;
	border-radius: 8px;
	font-size: 1.1rem;
	font-weight: 600;
	cursor: pointer;
	margin-bottom: 15px;
	transition: all 0.3s ease;
}

.checkout-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

/* Clear Cart Button */
.clear-cart-form {
	text-align: center;
}

.clear-cart-btn {
	background: none;
	color: #e74c3c;
	border: 2px solid #e74c3c;
	padding: 10px 20px;
	border-radius: 6px;
	cursor: pointer;
	font-size: 0.9rem;
	font-weight: 500;
	transition: all 0.3s ease;
}

.clear-cart-btn:hover {
	background: #e74c3c;
	color: white;
}

/* Delivery Info */
.delivery-info {
	background: white;
	padding: 20px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.delivery-info h4 {
	color: #2c3e50;
	margin-bottom: 15px;
	font-size: 1.1rem;
	font-weight: 600;
}

.delivery-details p {
	margin-bottom: 8px;
	font-size: 0.9rem;
	color: #7f8c8d;
}

/* Empty Cart */
.empty-cart {
	text-align: center;
	padding: 60px 20px;
}

.empty-cart-content {
	max-width: 400px;
	margin: 0 auto;
}

.empty-cart-icon {
	font-size: 4rem;
	margin-bottom: 20px;
}

.empty-cart h2 {
	color: #2c3e50;
	margin-bottom: 15px;
}

.empty-cart p {
	color: #7f8c8d;
	margin-bottom: 30px;
}

.shop-now-btn {
	display: inline-block;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	text-decoration: none;
	padding: 12px 30px;
	border-radius: 8px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.shop-now-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

/* Invoice Popup Styles */
.invoice-overlay {
	display: none;
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: rgba(0, 0, 0, 0.5);
	z-index: 1000;
}

.invoice-popup {
	position: absolute;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%);
	background: white;
	width: 90%;
	max-width: 500px;
	max-height: 80vh;
	overflow-y: auto;
	border-radius: 8px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
}

.invoice-header {
	background: #2c3e50;
	color: white;
	padding: 20px;
	text-align: center;
	position: relative;
}

.invoice-close {
	position: absolute;
	top: 10px;
	right: 15px;
	background: none;
	border: none;
	color: white;
	font-size: 20px;
	cursor: pointer;
}

.invoice-title {
	font-size: 1.5rem;
	margin: 0;
}

.invoice-body {
	padding: 20px;
}

.invoice-section {
	margin-bottom: 20px;
}

.invoice-section h4 {
	color: #2c3e50;
	font-size: 1rem;
	margin-bottom: 10px;
	border-bottom: 1px solid #eee;
	padding-bottom: 5px;
}

.customer-info p {
	margin: 5px 0;
	font-size: 0.9rem;
}

.invoice-item {
	display: flex;
	justify-content: space-between;
	padding: 8px 0;
	border-bottom: 1px solid #f5f5f5;
}

.invoice-item:last-child {
	border-bottom: none;
}

.item-name {
	font-weight: 600;
	font-size: 0.9rem;
}

.item-quantity {
	color: #666;
	font-size: 0.85rem;
}

.item-price {
	font-weight: 600;
	color: #e74c3c;
}

.invoice-summary {
	border-top: 2px solid #eee;
	padding-top: 15px;
}

.summary-line {
	display: flex;
	justify-content: space-between;
	margin-bottom: 8px;
	font-size: 0.9rem;
}

.summary-line.total {
	font-weight: 700;
	font-size: 1.1rem;
	color: #e74c3c;
	border-top: 1px solid #eee;
	padding-top: 10px;
	margin-top: 10px;
}

.invoice-footer {
	padding: 15px 20px;
	background: #f8f9fa;
	text-align: center;
}

.invoice-actions {
	display: flex;
	gap: 10px;
	justify-content: center;
}

.invoice-btn {
	padding: 10px 20px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 0.9rem;
}

.confirm-btn {
	background: #667eea;
	color: white;
}

.confirm-btn:hover {
	background: #5a67d8;
}

/* Responsive Design */
@media screen and (max-width: 768px) {
	.cart-content {
		grid-template-columns: 1fr;
		gap: 20px;
	}
	.cart-item {
		grid-template-columns: 1fr;
		gap: 15px;
		text-align: center;
	}
	.item-image {
		justify-self: center;
	}
	.cart-header h1 {
		font-size: 2rem;
	}
	.promo-input-group {
		flex-direction: column;
	}
	.invoice-popup {
		width: 95%;
		margin: 20px;
	}
	.invoice-actions {
		flex-direction: column;
		align-items: center;
	}
	.invoice-btn {
		width: 200px;
	}
}

@media screen and (max-width: 480px) {
	.cart-container {
		padding: 0 15px;
	}
	.cart-items-section, .cart-summary {
		padding: 20px 15px;
	}
	.invoice-body {
		padding: 20px;
	}
	.invoice-header {
		padding: 20px;
	}
}
</style>
</head>
<body>
	<%@ include file="component/navbar.jsp"%>

	<%
	// Get user from session
	user userObj = (user) session.getAttribute("user");
	if (userObj == null) {
		session.setAttribute("invalidMesg", "Access Denied, Please Login First");
		response.sendRedirect("login.jsp");
		return;
	}

	// Initialize cart DAO and get cart products for the user
	cartDaoImpl cdi = new cartDaoImpl(dbconnect.getConn());
	int userid = userObj.getId();
	List<Product> cartProducts = cdi.getAllCartProducts(userid);

	// Calculate totals safely
	int totalItems = 0;
	double subtotal = 0.0;
	double deliveryCharges = 0.0;
	double tax = 0.0;
	double totalAmount = 0.0;

	if (cartProducts != null && !cartProducts.isEmpty()) {
		for (Product p : cartProducts) {
			int quantity = 1;
			double price = 0.0;

			// Parse quantity safely
			try {
		quantity = Integer.parseInt(String.valueOf(p.getQuantity()));
			} catch (Exception e) {
		quantity = 1; // default if parsing fails
			}

			// Parse price safely
			try {
		// Assuming getPrice() returns String; adjust if it's already double
		price = Double.parseDouble(String.valueOf(p.getPrice()));
			} catch (Exception e) {
		price = 0.0;
			}

			totalItems += quantity;
			subtotal += price * quantity;
		}

		deliveryCharges = (subtotal >= 50000) ? 0.0 : 500.0;
		tax = subtotal * 0.18; // GST 18%
		totalAmount = subtotal + deliveryCharges + tax;
	}
	%>

	<div class="cart-container">
		<div class="cart-header">
			<h1>Your Shopping Cart</h1>
			<p class="cart-subtitle">Review your selected items before
				checkout</p>
		</div>

		<%
		// CORRECTED: Show empty cart when products are null or empty
		if (cartProducts == null || cartProducts.isEmpty()) {
		%>
		<!-- Empty Cart Message -->
		<div class="empty-cart">
			<div class="empty-cart-content">
				<div class="empty-cart-icon">🛒</div>
				<h2>Your cart is empty</h2>
				<p>Looks like you haven't added any items to your cart yet.</p>
				<a href="viewProduct.jsp" class="shop-now-btn">Start Shopping</a>
			</div>
		</div>
		<%
		} else {
		%>

		<div class="cart-content">
			<!-- Cart Items Section -->
			<div class="cart-items-section">
				<div class="cart-items-header">
					<h3>Cart Items</h3>
				</div>

				<%
				for (Product product : cartProducts) {
					int productQuantity = 1;
					try {
						productQuantity = Integer.parseInt(String.valueOf(product.getQuantity()));
					} catch (Exception e) {
						productQuantity = 1;
					}
				%>
				<!-- Cart Item -->
				<div class="cart-item">
					<div class="item-image">
						<img src="image?id=<%=product.getIdproducts()%>"
							alt="<%=product.getProduct_name()%>" />
					</div>
					<div class="item-details">
						<h4 class="item-name"><%=product.getProduct_name()%></h4>
						<p class="item-description"><%=product.getDescription() != null ? product.getDescription() : ""%></p>
					</div>
					<div class="item-quantity">
						<label>Quantity:</label>
						<form method="post" action="updateCart" class="quantity-form">
							<input type="hidden" name="productId"
								value="<%=product.getIdproducts()%>" /> <select name="quantity"
								onchange="this.form.submit()">
								<%
								for (int i = 1; i <= 5; i++) {
								%>
								<option value="<%=i%>"
									<%=(productQuantity == i) ? "selected" : ""%>>
									<%=i%>
								</option>
								<%
								}
								%>
							</select>
						</form>
					</div>
					<div class="item-price">
						<%
						double price = 0;
						try {
							price = Double.parseDouble(String.valueOf(product.getPrice()));
						} catch (Exception e) {
							price = 0.0;
						}
						%>
						<span class="price">₹<%=String.format("%.2f", price)%></span>
					</div>
					<div class="item-actions">
						<form method="post" action="removeFromFinalCart">
							<input type="hidden" name="productId"
								value="<%=product.getIdproducts()%>" /> <input type="hidden"
								name="userId" value="<%=userid%>" />
							<button type="submit" class="remove-btn"
								onclick="return confirm('Are you sure you want to remove this item?')">Remove</button>
						</form>
					</div>
				</div>
				<%
				}
				%>

				<!-- Continue Shopping Link -->
				<div class="continue-shopping">
					<a href="viewProduct.jsp" class="continue-btn">← Continue
						Shopping</a>
				</div>
			</div>

			<!-- Cart Summary Section -->
			<div class="cart-summary-section">
				<div class="cart-summary">
					<h3>Order Summary</h3>

					<div class="summary-row">
						<span>Subtotal (<%=totalItems%> items):
						</span> <span>₹<%=String.format("%.2f", subtotal)%></span>
					</div>

					<div class="summary-row">
						<span>Delivery Charges:</span> <span>₹<%=String.format("%.2f", deliveryCharges)%></span>
					</div>

					<div class="summary-row">
						<span>Tax (GST 18%):</span> <span>₹<%=String.format("%.2f", tax)%></span>
					</div>

					<hr class="summary-divider" />

					<div class="summary-row total">
						<span>Total Amount:</span> <span class="total-amount">₹<%=String.format("%.2f", totalAmount)%></span>
					</div>

					<!-- Promo Code Section -->
					<div class="delivery-info">
						<h4>Delivery Information</h4>
						<div class="delivery-details">
							<p>
								<strong>Free Delivery</strong> on orders above ₹50,000
							</p>
							<p>
								<strong>Estimated Delivery:</strong> 5-7 business days
							</p>
							<p>
								<strong>Assembly Service:</strong> Available at extra cost
							</p>
						</div>
					</div>

					<!-- Checkout Button - Modified to show invoice popup -->
					<button type="button" class="checkout-btn"
						onclick="showInvoicePopup()">Proceed to Checkout</button>

					<!-- Clear Cart Option -->
					<form method="post" action="clearCart" class="clear-cart-form"
						onsubmit="return confirm('Are you sure you want to clear all items from your cart?')">
						<input type="hidden" name="userid" value="<%=userid%>" />
						<button type="submit" class="clear-cart-btn">Clear Cart</button>
					</form>
				</div>
			</div>
		</div>

		<%
		}
		%>

	</div>

	<!-- Invoice Popup -->
	<div id="invoiceOverlay" class="invoice-overlay"
		onclick="closeInvoicePopup()">
		<div class="invoice-popup" onclick="event.stopPropagation()">
			<div class="invoice-header">
				<button class="invoice-close" onclick="closeInvoicePopup()">&times;</button>
				<h2 class="invoice-title">Invoice</h2>
			</div>

			<div class="invoice-body">
				<!-- Customer Information -->
				<div class="invoice-section">
					<h4>Customer Details</h4>
					<div class="customer-info">
						<p>
							<strong>Name:</strong>
							<%=userObj != null ? userObj.getFname() : "N/A"%></p>
						<p>
							<strong>Email:</strong>
							<%=userObj != null ? userObj.getEmail() : "N/A"%></p>
						<p>
							<strong>Date:</strong> <span id="orderDate"></span>
						</p>
					</div>
				</div>

				<!-- Order Items -->
				<div class="invoice-section">
					<div id="invoiceItems">
						<!-- Items will be populated by JavaScript -->
					</div>
				</div>

				<!-- Order Summary -->
				<div class="invoice-section">
					<div class="invoice-summary">
						<div class="summary-line">
							<span>Subtotal:</span> <span>₹<span id="invoiceSubtotal"><%=String.format("%.2f", subtotal)%></span></span>
						</div>
						<div class="summary-line">
							<span>Delivery:</span> <span>₹<span id="invoiceDelivery"><%=String.format("%.2f", deliveryCharges)%></span></span>
						</div>
						<div class="summary-line">
							<span>Tax:</span> <span>₹<span id="invoiceTax"><%=String.format("%.2f", tax)%></span></span>
						</div>
						<div class="summary-line total">
							<span>Total:</span> <span>₹<span id="invoiceTotal"><%=String.format("%.2f", totalAmount)%></span></span>
						</div>
					</div>
				</div>
			</div>

			<div class="invoice-footer">
				<div class="invoice-actions">
					<a href="checkout.jsp" class="invoice-btn confirm-btn"
						style="display: inline-block; text-align: center;">Confirm
						Order</a>
				</div>
			</div>

		</div>
	</div>

	<%@ include file="component/footer.jsp"%>

	<!-- Success/Error Messages -->
	<%
	String successMsg = (String) session.getAttribute("successMsg");
	String failedMsg = (String) session.getAttribute("failedMsg");
	String invalidMesg = (String) session.getAttribute("invalidMesg");

	if (successMsg != null) {
	%>
	<script>
		alert('<%=successMsg%>');
	</script>
	<%
	session.removeAttribute("successMsg");
	}

	if (failedMsg != null) {
	%>
	<script>
		alert('<%=failedMsg%>');
	</script>
	<%
	session.removeAttribute("failedMsg");
	}

	if (invalidMesg != null) {
	%>
	<script>
		alert('<%=invalidMesg%>');
	</script>
	<%
	session.removeAttribute("invalidMesg");
	}
	%>

	<script>
		// Cart products data for JavaScript
		var cartProducts = [
			<%if (cartProducts != null && !cartProducts.isEmpty()) {
	for (int i = 0; i < cartProducts.size(); i++) {
		Product product = cartProducts.get(i);
		int productQuantity = 1;
		double price = 0.0;

		try {
			productQuantity = Integer.parseInt(String.valueOf(product.getQuantity()));
		} catch (Exception e) {
			productQuantity = 1;
		}

		try {
			price = Double.parseDouble(String.valueOf(product.getPrice()));
		} catch (Exception e) {
			price = 0.0;
		}%>
			{
				name: "<%=product.getProduct_name().replace("\"", "\\\"")%>",
				description: "<%=product.getDescription() != null ? product.getDescription().replace("\"", "\\\"") : ""%>",
				quantity: <%=productQuantity%>,
				price: <%=price%>,
				total: <%=price * productQuantity%>
			}<%=i < cartProducts.size() - 1 ? "," : ""%>
			<%}
}%>
		];

		// Invoice popup functions
		function showInvoicePopup() {
			populateInvoiceItems();
			setOrderDate();
			document.getElementById('invoiceOverlay').style.display = 'block';
		}

		function closeInvoicePopup() {
			document.getElementById('invoiceOverlay').style.display = 'none';
		}

		function populateInvoiceItems() {
			const invoiceItemsContainer = document.getElementById('invoiceItems');
			let itemsHTML = '';

			cartProducts.forEach(function(product) {
				
			});

			invoiceItemsContainer.innerHTML = itemsHTML;
		}

		function setOrderDate() {
			const orderDate = new Date().toLocaleDateString('en-IN');
			document.getElementById('orderDate').textContent = orderDate;
		}

		// Close popup with Escape key
		document.addEventListener('keydown', function(event) {
			if (event.key === 'Escape') {
				closeInvoicePopup();
			}
		});
	</script>
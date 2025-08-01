<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"
	import="java.sql.Connection,com.yash.HomeVibes.util.dbconnect, com.yash.HomeVibes.entity.user"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - HomeVibe</title>
</head>
<body>
	<%@include file="component/navbar.jsp"%>
	<%
	if (u == null) {
		session.setAttribute("invalidMesg", "Access Denied, Please Login First");
		response.sendRedirect("login.jsp");
		return;
	}
	%>
	<div class="admin-container">
		<div class="admin-header">
			<h1>
				<i class="fas fa-tachometer-alt"></i> Admin Dashboard
			</h1>
			<p>
				Welcome back,
				<%=u != null ? u.getFname() : "Admin"%>!
			</p>
		</div>

		<!-- Admin Actions -->
		<div class="admin-actions">
			<div class="action-card">
				<div class="action-icon">
					<i class="fas fa-plus-circle"></i>
				</div>
				<div class="action-content">
					<h3>Add New Product</h3>
					<p>Add new items to your inventory</p>
					<button class="action-btn" onclick="showAddItemForm()">
						<i class="fas fa-plus"></i> Add Item
					</button>
				</div>
			</div>

			<div class="action-card">
				<div class="action-icon">
					<i class="fas fa-users"></i>
				</div>
				<div class="action-content">
					<h3>View Customers</h3>
					<p>Manage customer accounts and information</p>
					<a href="viewCustomers.jsp" class="action-btn" onclick="showCustomers()">
						<i class="fas fa-eye"></i> View Customers
					</a>
				</div>
			</div>

			<div class="action-card">
				<div class="action-icon">
					<i class="fas fa-box-open"></i>
				</div>
				<div class="action-content">
					<h3>Manage Products</h3>
					<p>View and manage all products</p>
					<a href="adminProductView.jsp" class="action-btn"> <i
						class="fas fa-boxes"></i> View Products
					</a>



				</div>
			</div>
		</div>

		<!-- Add Item Form Modal -->
		<div id="addItemModal" class="modal">
			<div class="modal-content">
				<div class="modal-header">
					<h2>
						<i class="fas fa-plus"></i> Add New Product
					</h2>
					<span class="close" onclick="closeModal('addItemModal')">&times;</span>
				</div>
				<form class="add-item-form" action="viewProduct" method="post"
					enctype="multipart/form-data">
					<div class="form-row">
						<div class="form-group">
							<label for="productName">Product Name</label> <input type="text"
								id="productName" name="productName" required>
						</div>
						<div class="form-group">
							<label for="category">Category</label> <select id="category"
								name="category" required>
								<option value="">Select Category</option>
								<option value="furniture">Furniture</option>
								<option value="lighting">Lighting</option>
								<option value="decor">Rugs</option>
								<option value="textiles">Wall Decor</option>
							</select>
						</div>
					</div>
					<div class="form-row">
						<div class="form-group">
							<label for="price">Price (₹)</label> <input type="number"
								id="price" name="price" step="0.01" required>
						</div>
						<div class="form-group">
							<label for="stock">Stock Quantity</label> <input type="number"
								id="quantity" name="quantity" required>
						</div>
					</div>
					<div class="form-group">
						<label for="description">Description</label>
						<textarea id="description" name="description" rows="4" required></textarea>
					</div>
					<div class="form-group">
						<label for="productImage">Product Image</label> <input type="file"
							id="productImage" name="productImage" accept="image/*" required>
					</div>
					<div class="form-actions">
						<button type="button" class="cancel-btn"
							onclick="closeModal('addItemModal')">Cancel</button>
						<button type="submit" class="submit-btn">
							<i class="fas fa-plus"></i> Add Product
						</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<script>
		// Modal functions
		function showAddItemForm() {
			document.getElementById('addItemModal').style.display = 'block';
		}

		function showCustomers() {
			document.getElementById('customersModal').style.display = 'block';
		}

		function closeModal(modalId) {
			document.getElementById(modalId).style.display = 'none';
		}

		// Close modal when clicking outside
		window.onclick = function(event) {
			const modals = document.getElementsByClassName('modal');
			for (let i = 0; i < modals.length; i++) {
				if (event.target === modals[i]) {
					modals[i].style.display = 'none';
				}
			}
		}

		// Customer management functions
		function editCustomer(id) {
			alert('Edit customer with ID: ' + id);
			// Add your edit logic here
		}

		function deleteCustomer(id) {
			if (confirm('Are you sure you want to delete this customer?')) {
				alert('Delete customer with ID: ' + id);
				// Add your delete logic here
			}
		}
	</script>

	<%@include file="component/footer.jsp"%>


</body>
</html>
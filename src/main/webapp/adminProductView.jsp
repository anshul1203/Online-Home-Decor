<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"
	import="com.yash.HomeVibes.util.dbconnect,com.yash.HomeVibes.entity.user,com.yash.HomeVibes.daoImpl.productDaoImpl, com.yash.HomeVibes.entity.Product, com.yash.HomeVibes.daoImpl.productDaoImpl, java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Products - Admin Panel</title>
<link rel="stylesheet" href="component/style.css">
<style>
/* Admin Panel Styles */
.admin-container {
	max-width: 1200px;
	margin: 0 auto;
	padding: 20px;
	background-color: #f8f9fa;
	min-height: calc(100vh - 140px);
}

.admin-header {
	background-color: #2c3e50;
	color: white;
	padding: 20px;
	border-radius: 8px;
	margin-bottom: 30px;
	text-align: center;
}

.admin-header h1 {
	margin: 0;
	font-size: 28px;
	font-weight: bold;
}

.admin-header p {
	margin: 10px 0 0 0;
	color: #bdc3c7;
	font-size: 16px;
}

.products-table-container {
	background-color: white;
	border-radius: 8px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	overflow: hidden;
}

.table-header {
	background-color: #34495e;
	color: white;
	padding: 15px 20px;
	border-bottom: 2px solid #2c3e50;
}

.table-header h2 {
	margin: 0;
	font-size: 20px;
	font-weight: 600;
}

.products-table {
	width: 100%;
	border-collapse: collapse;
	margin: 0;
}

.products-table th {
	background-color: #e74c3c;
	color: white;
	padding: 15px;
	text-align: left;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 0.5px;
	border-bottom: 2px solid #c0392b;
}

.products-table td {
	padding: 15px;
	border-bottom: 1px solid #ecf0f1;
	vertical-align: middle;
}

.products-table tr:hover {
	background-color: #f8f9fa;
}

.products-table tr:last-child td {
	border-bottom: none;
}

.product-image {
	width: 30px;
	height: 30px;
	object-fit: cover;
	border-radius: 4px;
	border: 1px solid #ecf0f1;
}

.product-name {
	font-weight: 600;
	color: #2c3e50;
	font-size: 16px;
}

.product-quantity {
	color: #7f8c8d;
	font-weight: 600;
	font-size: 16px;
	text-align: center;
}

.product-price {
	color: #27ae60;
	font-weight: 600;
	font-size: 16px;
}

.action-buttons {
	display: flex;
	gap: 10px;
}

.btn {
	padding: 8px 15px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	font-size: 14px;
	font-weight: 500;
	text-decoration: none;
	display: inline-block;
	text-align: center;
	transition: all 0.3s ease;
}

.btn-edit {
	background-color: #3498db;
	color: white;
}

.btn-edit:hover {
	background-color: #2980b9;
	transform: translateY(-1px);
}

.btn-delete {
	background-color: #e74c3c;
	color: white;
}

.btn-delete:hover {
	background-color: #c0392b;
	transform: translateY(-1px);
}

.id-column {
	font-weight: bold;
	color: #7f8c8d;
	text-align: center;
}

/* Responsive Design */
@media screen and (max-width: 768px) {
	.admin-container {
		padding: 10px;
	}
	.products-table {
		font-size: 14px;
	}
	.products-table th, .products-table td {
		padding: 10px 8px;
	}
	.product-image {
		width: 25px;
		height: 25px;
	}
	.action-buttons {
		flex-direction: column;
		gap: 5px;
	}
	.btn {
		padding: 6px 12px;
		font-size: 12px;
	}
}

@media screen and (max-width: 480px) {
	.admin-header h1 {
		font-size: 24px;
	}
	.table-header h2 {
		font-size: 18px;
	}
	.products-table th {
		font-size: 12px;
		padding: 8px 5px;
	}
	.products-table td {
		padding: 8px 5px;
	}
	.product-image {
		width: 20px;
		height: 20px;
	}
}
</style>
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
			<h1>Admin Panel</h1>
			<p>Manage your products efficiently</p>
		</div>

		<div class="products-table-container">
			<div class="table-header">
				<h2>Products Management</h2>
			</div>

			<table class="products-table">
				<thead>
					<tr>
						<th>ID</th>
						<th>Image</th>
						<th>Product Name</th>
						<th>Quantity</th>
						<th>Price</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>
					<%
					productDaoImpl idi = new productDaoImpl(dbconnect.getConn());
					List<Product> product = idi.getAllProducts();
					for (Product p : product) {
					%>
					<tr>
						<td class="id-column"><%=p.getIdproducts()%></td>
						<td><img src="image?id=<%=p.getIdproducts()%>"
							alt="Product 1" class="product-image"></td>
						<td class="product-name"><%=p.getProduct_name()%></td>
						<td class="product-quantity"><%=p.getQuantity()%></td>
						<td class="product-price">₹<%=p.getPrice()%></td>
						<td>
							<div class="action-buttons">
								<a href="editProduct.jsp?pid=<%=p.getIdproducts()%>"
									class="btn btn-edit">Edit</a> <a
									href="deleteProduct?pid=<%=p.getIdproducts()%>"
									class="btn btn-delete">Delete</a>
							</div>
						</td>
					</tr>
					<%
					}
					%>
					<tr>
				</tbody>
			</table>
		</div>
	</div>

	<%@include file="component/footer.jsp"%>
</body>
</html>
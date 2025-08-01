<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"
	import="com.yash.HomeVibes.util.dbconnect,com.yash.HomeVibes.entity.user, com.yash.HomeVibes.daoImpl.userDaoImpl, java.util.List"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Details</title>
<link rel="stylesheet" href="component/style.css" />
<style>
/* Customer Details Page Styles */
.main-container {
	max-width: 1200px;
	margin: 0 auto;
	padding: 20px;
	min-height: calc(100vh - 140px);
}

.page-header {
	background: linear-gradient(135deg, #2c3e50, #34495e);
	color: white;
	padding: 30px;
	border-radius: 10px;
	margin-bottom: 30px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.page-title {
	font-size: 28px;
	font-weight: bold;
	margin: 0;
	text-align: center;
}

.page-subtitle {
	text-align: center;
	margin: 10px 0 0 0;
	opacity: 0.9;
	font-size: 16px;
}

.action-section {
	background: white;
	padding: 25px;
	border-radius: 10px;
	margin-bottom: 30px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.btn {
	padding: 12px 25px;
	border: none;
	border-radius: 25px;
	cursor: pointer;
	font-size: 14px;
	font-weight: 500;
	transition: all 0.3s ease;
	text-decoration: none;
	display: inline-block;
	text-align: center;
}

.btn-primary {
	background: linear-gradient(135deg, #e74c3c, #c0392b);
	color: white;
}

.btn-primary:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3);
}

.btn-secondary {
	background: #95a5a6;
	color: white;
}

.btn-secondary:hover {
	background: #7f8c8d;
	transform: translateY(-2px);
}

.btn-success {
	background: #27ae60;
	color: white;
}

.btn-success:hover {
	background: #229954;
	transform: translateY(-2px);
}

.btn-warning {
	background: #f39c12;
	color: white;
}

.btn-warning:hover {
	background: #e67e22;
	transform: translateY(-2px);
}

.btn-danger {
	background: #e74c3c;
	color: white;
}

.btn-danger:hover {
	background: #c0392b;
	transform: translateY(-2px);
}

.customers-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 25px;
	margin-bottom: 30px;
}

.customer-card {
	background: white;
	border-radius: 15px;
	padding: 25px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
	transition: all 0.3s ease;
	border: 1px solid #f0f0f0;
}

.customer-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
}

.customer-header {
	display: flex;
	align-items: center;
	margin-bottom: 20px;
	padding-bottom: 15px;
	border-bottom: 2px solid #f8f9fa;
}

.customer-avatar {
	width: 60px;
	height: 60px;
	border-radius: 50%;
	background: linear-gradient(135deg, #e74c3c, #c0392b);
	display: flex;
	align-items: center;
	justify-content: center;
	color: white;
	font-size: 24px;
	font-weight: bold;
	margin-right: 15px;
}

.customer-info h3 {
	margin: 0 0 5px 0;
	font-size: 20px;
	color: #2c3e50;
}

.customer-id {
	color: #7f8c8d;
	font-size: 14px;
	font-weight: normal;
}

.customer-details {
	margin-bottom: 20px;
}

.detail-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 8px 0;
	border-bottom: 1px solid #f0f0f0;
}

.detail-row:last-child {
	border-bottom: none;
}

.detail-label {
	font-weight: 600;
	color: #2c3e50;
	font-size: 14px;
}

.detail-value {
	color: #7f8c8d;
	font-size: 14px;
	text-align: right;
}

.customer-status {
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 600;
	text-transform: uppercase;
}

.status-active {
	background: #d5f4e6;
	color: #27ae60;
}

.status-inactive {
	background: #fadbd8;
	color: #e74c3c;
}

.status-pending {
	background: #fef9e7;
	color: #f39c12;
}

.customer-actions {
	display: flex;
	gap: 10px;
	justify-content: center;
}

.btn-sm {
	padding: 8px 15px;
	font-size: 12px;
}

.customers-table, .table, .table-responsive {
	display: none;
}

.pagination {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 10px;
	margin-top: 30px;
}

.page-info {
	color: #7f8c8d;
	font-size: 14px;
}

.no-customers {
	text-align: center;
	padding: 60px 20px;
	color: #7f8c8d;
}

.no-customers-icon {
	font-size: 48px;
	margin-bottom: 20px;
	opacity: 0.5;
}

/* Responsive Design */
@media screen and (max-width: 768px) {
	.main-container {
		padding: 15px;
	}
	.customers-grid {
		grid-template-columns: 1fr;
		gap: 15px;
	}
	.customer-header {
		flex-direction: column;
		text-align: center;
	}
	.customer-avatar {
		margin: 0 0 10px 0;
	}
	.customer-actions {
		flex-direction: column;
	}
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>
	

	<div class="main-container">
		<!-- Page Header -->
		<div class="page-header">
			<h1 class="page-title">Customer Management</h1>
			<p class="page-subtitle">View and manage all customer information</p>
		</div>

		<!-- Search and Filter Section -->
		<form method="GET" action="viewCustomers.jsp">
			<div style="display: flex; justify-content: flex-end;">
				<a href="addAdmin.jsp" class="btn btn-success">Add New Admin</a>
			</div>
		</form>
		<br>

		<!-- Customer Cards Grid - FIXED: Move customers-grid outside the loop -->
		<div class="customers-grid">
			<%
			userDaoImpl udi = new userDaoImpl(dbconnect.getConn());
			List<user> users = udi.getAllUsers();

			for (user c : users) {
			%>
			<div class="customer-card">
				<div class="customer-header">
					<div class="customer-avatar"></div>
					<div class="customer-info">
						<h3><%=c.getFname() +" "+ c.getLname() %></h3>
					</div>
				</div>
				<div class="customer-details">
					<div class="detail-row">
						<span class="detail-label">Email:</span> <span
							class="detail-value"><%=c.getEmail()%></span>
					</div>

					<div class="detail-row">
						<span class="detail-label">Role:</span> <span class="detail-value"><%=c.getRole()%></span>
					</div>
				</div>
			</div>
			<%
			}
			%>
		</div>

		<!-- No Customers Message (Show when no data) -->
		<%
		if (users == null || users.isEmpty()) {
		%>
		<div class="no-customers">
			<div class="no-customers-icon">👥</div>
			<h3>No Customers Found</h3>
			<p>There are no customers matching your search criteria.</p>
			<a href="addCustomer.jsp" class="btn btn-primary">Add First
				Customer</a>
		</div>
		<%
		}
		%>
	</div>

	<%@include file="component/footer.jsp"%>

	<script>
		function deleteCustomer(customerId) {
			if (confirm('Are you sure you want to delete this customer? This action cannot be undone.')) {
				// Add your delete logic here
				// Example: window.location.href = 'deleteCustomer.jsp?id=' + customerId;
				alert('Delete functionality would be implemented here');
			}
		}
	</script>
</body>
</html>
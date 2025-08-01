<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Sign up</title>
<style>
/* Success and error message styles */
.alert-success {
	color: #155724;
	background-color: #d4edda;
	border: 1px solid #c3e6cb;
	border-radius: 5px;
	padding: 10px 18px;
	margin: 15px 0 0 0;
	font-size: 1rem;
	display: flex;
	align-items: center;
	gap: 8px;
}

.alert-error {
	color: #721c24;
	background-color: #f8d7da;
	border: 1px solid #f5c6cb;
	border-radius: 5px;
	padding: 10px 18px;
	margin: 15px 0 0 0;
	font-size: 1rem;
	display: flex;
	align-items: center;
	gap: 8px;
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>
	<main class="main-content">
		<div class="signup-container">
			<div class="signup-header">
				<h1 class="signup-title">Create Admin Account</h1>
				<p class="signup-subtitle">Join us today and get started</p>

				<!-- Success and Error Messages BELOW subtitle -->
				<%
				HttpSession ses = request.getSession();
				String successMsg = (String) ses.getAttribute("successMsg");
				String errorMsg = (String) ses.getAttribute("errorMsg");

				if (successMsg != null) {
				%>
				<div class="alert-success">
					&#10003;
					<!-- checkmark icon -->
					<%=successMsg%>
				</div>
				<%
				ses.removeAttribute("successMsg");
				}

				if (errorMsg != null) {
				%>
				<div class="alert-error">
					&#9888;
					<!-- warning icon -->
					<%=errorMsg%>
				</div>
				<%
				ses.removeAttribute("errorMsg");
				}
				%>
			</div>

			<form class="signup-form" action="/HomeVibes/registerAdmin" method="POST">
				<div class="form-row">
					<div class="form-group">
						<input type="text" class="form-input" placeholder="First Name"
							name="firstName" required>
					</div>
					<div class="form-group">
						<input type="text" class="form-input" placeholder="Last Name"
							name="lastName" required>
					</div>
				</div>

				<div class="form-group full-width">
					<input type="email" class="form-input" placeholder="Email Address"
						name="email" required>
				</div>

				<div class="form-group full-width">
					<input type="password" class="form-input" placeholder="Password"
						name="password" id="password" required> <span
						class="password-toggle" onclick="togglePassword()">👁️</span>
				</div>

				<button type="submit" class="signup-btn-main">Create
					Account</button>
			</form>

			<div class="login-link">
				Already have an account? <a href="login.jsp">Log in here</a>
			</div>
		</div>
	</main>
	<%@include file="component/footer.jsp"%>
</body>
</html>

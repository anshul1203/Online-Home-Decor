<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<style>
.login-message {
	background-color: #d4edda;
	color: #155724;
	border: 1px solid #c3e6cb;
	border-radius: 4px;
	padding: 10px 15px;
	margin: 10px 0;
	font-size: 14px;
}

.login-message p {
	margin: 0;
	font-weight: 500;
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>

	<section class="login-section">
		<div class="login-container">
			<div class="login-card">
				<div class="login-header">
					<h2 class="login-title">Welcome Back</h2>
					<p class="login-subtitle">Log in to your account</p>
					<%
					String logMsg = (String) session.getAttribute("InvalidMsg");
					if (logMsg != null) {
					%>
					<div class="login-message">
						<p><%=logMsg%></p>
					</div>
					<%
					session.removeAttribute("logMsg");
					}
					%>
				</div>

				<form class="login-form" action="login" method="post">
					<div class="form-group">
						<label for="email" class="form-label">Email Address</label> <input
							type="email" id="email" name="email" class="form-input"
							placeholder="Enter your email" required>
					</div>

					<div class="form-group">
						<label for="password" class="form-label">Password</label> <input
							type="password" id="password" name="password" class="form-input"
							placeholder="Enter your password" required>
					</div>

					<div class="form-options">
						<a href="#" class="forgot-password">Forgot password?</a>
					</div>

					<button type="submit" class="login-btn">Log In</button>

					<div class="signup-link">
						<p>
							Don't have an account? <a href="register.jsp" class="signup-text">Sign
								up</a>
						</p>
					</div>
				</form>
			</div>
		</div>
	</section>

	<%@include file="component/footer.jsp"%>

</body>
</html>
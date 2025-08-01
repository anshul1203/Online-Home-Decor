<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="com.yash.HomeVibes.util.dbconnect"
	import="com.yash.HomeVibes.daoImpl.productDaoImpl"
	import="com.yash.HomeVibes.entity.Product"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Product - Admin Panel</title>
<link rel="stylesheet" href="css/style.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css"
	rel="stylesheet">
<style>
/* Edit Product Form Styles */
.edit-product-container {
	min-height: calc(100vh - 70px);
	background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
	padding: 40px 0;
}

.edit-product-wrapper {
	max-width: 900px;
	margin: 0 auto;
	background: white;
	border-radius: 15px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
	overflow: hidden;
}

.form-header {
	background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
	color: white;
	padding: 30px;
	text-align: center;
}

.form-header h2 {
	margin: 0 0 10px 0;
	font-size: 28px;
	font-weight: 600;
}

.form-header h2 i {
	margin-right: 10px;
	color: #e74c3c;
}

.form-header p {
	margin: 0;
	opacity: 0.8;
	font-size: 16px;
}

.edit-product-form {
	padding: 40px;
}

.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 30px;
	margin-bottom: 25px;
}

.form-group {
	margin-bottom: 25px;
}

.form-group label {
	display: block;
	margin-bottom: 8px;
	font-weight: 600;
	color: #2c3e50;
	font-size: 14px;
}

.form-group label i {
	margin-right: 8px;
	color: #e74c3c;
	width: 16px;
}

.form-group input, .form-group select, .form-group textarea {
	width: 100%;
	padding: 12px 15px;
	border: 2px solid #e0e6ed;
	border-radius: 8px;
	font-size: 14px;
	transition: all 0.3s ease;
	background-color: #f8f9fa;
}

.form-group input:focus, .form-group select:focus, .form-group textarea:focus
	{
	outline: none;
	border-color: #e74c3c;
	background-color: white;
	box-shadow: 0 0 0 3px rgba(231, 76, 60, 0.1);
}

.form-group select {
	cursor: pointer;
	background-image:
		url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 20 20'%3e%3cpath stroke='%236b7280' stroke-linecap='round' stroke-linejoin='round' stroke-width='1.5' d='M6 8l4 4 4-4'/%3e%3c/svg%3e");
	background-position: right 12px center;
	background-repeat: no-repeat;
	background-size: 16px;
	padding-right: 40px;
}

.form-group textarea {
	resize: vertical;
	min-height: 100px;
	font-family: inherit;
}

.character-count {
	display: block;
	text-align: right;
	font-size: 12px;
	color: #bdc3c7;
	margin-top: 5px;
}

.error-message {
	color: #e74c3c;
	font-size: 12px;
	margin-top: 5px;
	display: block;
}

/* Image Upload Section */
.image-upload-section {
	border: 2px dashed #e0e6ed;
	border-radius: 8px;
	padding: 20px;
	background-color: #f8f9fa;
}

.current-image, .new-image-upload {
	margin-bottom: 20px;
}

.current-image:last-child, .new-image-upload:last-child {
	margin-bottom: 0;
}

.current-image h4, .new-image-upload h4 {
	margin: 0 0 15px 0;
	color: #2c3e50;
	font-size: 16px;
	font-weight: 600;
}

.image-preview {
	position: relative;
	display: inline-block;
	max-width: 200px;
	border-radius: 8px;
	overflow: hidden;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.image-preview img {
	width: 100%;
	height: 150px;
	object-fit: cover;
	display: block;
}

.remove-image {
	position: absolute;
	top: 10px;
	right: 10px;
	background: #e74c3c;
	color: white;
	border: none;
	width: 30px;
	height: 30px;
	border-radius: 50%;
	cursor: pointer;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 14px;
	transition: all 0.3s ease;
}

.remove-image:hover {
	background: #c0392b;
	transform: scale(1.1);
}

.file-upload-wrapper {
	position: relative;
	display: inline-block;
}

.file-upload-wrapper input[type="file"] {
	position: absolute;
	opacity: 0;
	width: 100%;
	height: 100%;
	cursor: pointer;
}

.file-upload-label {
	display: inline-block;
	padding: 12px 20px;
	background: #e74c3c;
	color: white;
	border-radius: 8px;
	cursor: pointer;
	transition: all 0.3s ease;
	font-weight: 500;
}

.file-upload-label:hover {
	background: #c0392b;
	transform: translateY(-2px);
}

.file-upload-label i {
	margin-right: 8px;
}

/* Form Actions */
.form-actions {
	margin-top: 40px;
	padding-top: 30px;
	border-top: 2px solid #e0e6ed;
	display: flex;
	justify-content: flex-end;
	gap: 15px;
}

.btn {
	padding: 12px 25px;
	border: none;
	border-radius: 8px;
	font-size: 14px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
	text-decoration: none;
	display: inline-flex;
	align-items: center;
	gap: 8px;
}

.btn-primary {
	background: #e74c3c;
	color: white;
}

.btn-primary:hover {
	background: #c0392b;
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
	box-shadow: 0 5px 15px rgba(149, 165, 166, 0.3);
}

/* Responsive Design */
@media screen and (max-width: 768px) {
	.edit-product-container {
		padding: 20px 10px;
	}
	.edit-product-wrapper {
		margin: 0 10px;
		border-radius: 10px;
	}
	.form-header {
		padding: 20px;
	}
	.form-header h2 {
		font-size: 24px;
	}
	.edit-product-form {
		padding: 20px;
	}
	.form-row {
		grid-template-columns: 1fr;
		gap: 20px;
		margin-bottom: 20px;
	}
	.form-group {
		margin-bottom: 20px;
	}
	.form-actions {
		flex-direction: column;
		gap: 10px;
	}
	.btn {
		width: 100%;
		justify-content: center;
	}
	.image-preview {
		max-width: 150px;
	}
	.image-preview img {
		height: 120px;
	}
}

@media screen and (max-width: 480px) {
	.edit-product-wrapper {
		margin: 0 5px;
	}
	.form-header {
		padding: 15px;
	}
	.form-header h2 {
		font-size: 20px;
	}
	.edit-product-form {
		padding: 15px;
	}
	.form-group input, .form-group select, .form-group textarea {
		padding: 10px 12px;
	}
	.image-upload-section {
		padding: 15px;
	}
	.image-preview {
		max-width: 120px;
	}
	.image-preview img {
		height: 100px;
	}
}

/* Loading and Success States */
.btn:disabled {
	opacity: 0.6;
	cursor: not-allowed;
	transform: none !important;
}

.form-group.success input, .form-group.success select, .form-group.success textarea
	{
	border-color: #27ae60;
}

.form-group.error input, .form-group.error select, .form-group.error textarea
	{
	border-color: #e74c3c;
}

/* Animation for form elements */
.form-group {
	animation: fadeInUp 0.5s ease forwards;
}

@
keyframes fadeInUp {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* Hover effects for better UX */
.form-group:hover label {
	color: #e74c3c;
}

.image-upload-section:hover {
	border-color: #e74c3c;
	background-color: #fff;
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%><br>
	<%
	if (u == null) {
		session.setAttribute("invalidMesg", "Access Denied, Please Login First");
		response.sendRedirect("login.jsp");
		return;
	}
	%>

	<div class="edit-product-container">
		<div class="edit-product-wrapper">

			<%
			String productParam = request.getParameter("pid");
			Product p = null;
			boolean showProduct = false;
			if (productParam != null && !productParam.trim().isEmpty()) {
				try {
					int pid = Integer.parseInt(productParam);
					productDaoImpl pdi = new productDaoImpl(dbconnect.getConn());
					p = pdi.getProductById(pid);
					if (p != null && p.getIdproducts() != 0) {
				showProduct = true;
					}
				} catch (Exception e) {
					// Optionally: log/e.printStackTrace();
				}
			}
			if (showProduct) {
			%>
			<form action="UpdateProductServlet" method="post"
				enctype="multipart/form-data" class="edit-product-form"
				id="editProductForm">
				<!-- Hidden field for product ID -->
				<input type="hidden" name="pid" value="<%=p.getIdproducts()%>">

				<div class="form-row">
					<div class="form-group">
						<label for="productName"> <i class="fas fa-box"></i>
							Product Name *
						</label> <input type="text" id="productName" name="productName"
							value="<%=p.getProduct_name()%>" required> <span
							class="error-message" id="nameError"></span>
					</div>
					<div class="form-group">
						<label for="category"> <i class="fas fa-tags"></i>
							Category *
						</label> <select id="category" name="category" required>
							<option value="">Select Category</option>
							<option value="furniture"
								<%="furniture".equalsIgnoreCase(p.getCategory()) ? "selected" : ""%>>Furniture</option>
							<option value="lighting"
								<%="lighting".equalsIgnoreCase(p.getCategory()) ? "selected" : ""%>>Lighting</option>
							<option value="rugs"
								<%="rugs".equalsIgnoreCase(p.getCategory()) ? "selected" : ""%>>Rugs</option>
							<option value="wall decor"
								<%="wall decor".equalsIgnoreCase(p.getCategory()) ? "selected" : ""%>>Wall-Decor</option>
						</select> <span class="error-message" id="categoryError"></span>
					</div>
				</div>

				<div class="form-row">
					<div class="form-group">
						<label for="price"> <i class="fas fa-rupee-sign"></i>
							Price *
						</label> <input type="number" id="price" name="price" step="0.01" min="0"
							value="<%=p.getPrice()%>" required> <span
							class="error-message" id="priceError"></span>
					</div>
					<div class="form-group">
						<label for="quantity"> <i class="fas fa-warehouse"></i>
							Quantity *
						</label> <input type="number" id="quantity" name="quantity" min="0"
							value="<%=p.getQuantity()%>" required /> <span
							class="error-message" id="quantityError"></span>
					</div>
				</div>

				<div class="form-group">
					<label for="description"> <i class="fas fa-align-left"></i>
						Description
					</label>
					<textarea id="description" name="description" rows="4"
						placeholder="Enter product description..."><%=p.getDescription()%></textarea>
					<span class="character-count">0/500 characters</span>
				</div>

				<div class="form-group">
					<label for="productImage"> <i class="fas fa-image"></i>
						Product Image
					</label>
					<div class="image-upload-section">
						<div class="current-image" id="currentImageSection">
							<h4>Current Image:</h4>
							<div class="image-preview">
								<img src="image?id=<%=p.getIdproducts()%>"
									alt="Current Product Image" id="currentImage">
							</div>
						</div>
						<div class="new-image-upload">
							<h4>Upload New Image:</h4>
							<div class="file-upload-wrapper">
								<input type="file" id="productImage" name="productImage"
									accept="image/*"> <label for="productImage"
									class="file-upload-label"> <i
									class="fas fa-cloud-upload-alt"></i> <span>Choose Image</span>
								</label>
							</div>
							<div class="image-preview" id="newImagePreview"
								style="display: none;">
								<img src="" alt="New Product Image" id="newImage">
								<button type="button" class="remove-image"
									onclick="removeNewImage()">
									<i class="fas fa-times"></i>
								</button>
							</div>
						</div>
					</div>
					<span class="error-message" id="imageError"></span>
				</div>

				<div class="form-actions">
					<button type="button" class="btn btn-secondary"
						onclick="window.history.back()">
						<i class="fas fa-arrow-left"></i> Cancel
					</button>
					<button type="submit" class="btn btn-primary">
						<i class="fas fa-save"></i> Update Product
					</button>
				</div>
			</form>
			<%
			} else {
			%>
			<p style="text-align: center; color: red; margin: 50px;">Product
				not found or invalid product ID!</p>
			<%
			}
			%>

		</div>
	</div>

	<%@include file="component/footer.jsp"%>
</body>
</html>

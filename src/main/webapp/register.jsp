<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign up</title>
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

/* Password validation styles */
.password-container {
    position: relative;
}

.password-requirements {
    margin-top: 8px;
    padding: 12px;
    background-color: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    font-size: 0.875rem;
    display: none;
}

.password-requirements.show {
    display: block;
}

.requirement {
    display: flex;
    align-items: center;
    margin: 4px 0;
    transition: color 0.3s ease;
}

.requirement.valid {
    color: #28a745;
}

.requirement.invalid {
    color: #dc3545;
}

.requirement-icon {
    margin-right: 8px;
    font-weight: bold;
}

.password-strength {
    margin-top: 8px;
    height: 4px;
    background-color: #e9ecef;
    border-radius: 2px;
    overflow: hidden;
    display: none;
}

.password-strength.show {
    display: block;
}

.strength-bar {
    height: 100%;
    transition: width 0.3s ease, background-color 0.3s ease;
    width: 0%;
}

.strength-weak { background-color: #dc3545; }
.strength-fair { background-color: #ffc107; }
.strength-good { background-color: #17a2b8; }
.strength-strong { background-color: #28a745; }

.password-toggle {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    cursor: pointer;
    user-select: none;
}

.form-input.invalid {
    border-color: #dc3545;
    box-shadow: 0 0 0 0.2rem rgba(220, 53, 69, 0.25);
}

.form-input.valid {
    border-color: #28a745;
    box-shadow: 0 0 0 0.2rem rgba(40, 167, 69, 0.25);
}
</style>
</head>
<body>
<%@include file="component/navbar.jsp"%>
<main class="main-content">
    <div class="signup-container">
        <div class="signup-header">
            <h1 class="signup-title">Create Account</h1>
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

        <form class="signup-form" action="/HomeVibes/register" method="POST" onsubmit="return validateForm()">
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
                <div class="password-container">
                    <input type="password" class="form-input" placeholder="Password"
                        name="password" id="password" required 
                        oninput="validatePassword()" 
                        onfocus="showPasswordRequirements()"
                        onblur="hidePasswordRequirements()"> 
                    <span class="password-toggle" onclick="togglePassword()">👁️</span>
                </div>
                
                <!-- Password Requirements -->
                <div id="passwordRequirements" class="password-requirements">
                    <div class="requirement" id="lengthReq">
                        <span class="requirement-icon">✗</span>
                        At least 8 characters long
                    </div>
                    <div class="requirement" id="uppercaseReq">
                        <span class="requirement-icon">✗</span>
                        At least one uppercase letter
                    </div>
                    <div class="requirement" id="lowercaseReq">
                        <span class="requirement-icon">✗</span>
                        At least one lowercase letter
                    </div>
                    <div class="requirement" id="numberReq">
                        <span class="requirement-icon">✗</span>
                        At least one number
                    </div>
                    <div class="requirement" id="specialReq">
                        <span class="requirement-icon">✗</span>
                        At least one special character (!@#$%^&*)
                    </div>
                </div>
                
                <!-- Password Strength Indicator -->
                <div id="passwordStrength" class="password-strength">
                    <div id="strengthBar" class="strength-bar"></div>
                </div>
            </div>

            <button type="submit" class="signup-btn-main" id="submitBtn" disabled>Create Account</button>
        </form>

        <div class="login-link">
            Already have an account? <a href="login.jsp">Log in here</a>
        </div>
    </div>
</main>
<%@include file="component/footer.jsp"%>

<script>
function togglePassword() {
    const passwordField = document.getElementById("password");
    const passwordToggle = document.querySelector(".password-toggle");
    
    if (passwordField.type === "password") {
        passwordField.type = "text";
        passwordToggle.textContent = "🙈";
    } else {
        passwordField.type = "password";
        passwordToggle.textContent = "👁️";
    }
}

function showPasswordRequirements() {
    document.getElementById("passwordRequirements").classList.add("show");
    document.getElementById("passwordStrength").classList.add("show");
}

function hidePasswordRequirements() {
    // Don't hide if password is being typed
    const password = document.getElementById("password").value;
    if (password.length === 0) {
        document.getElementById("passwordRequirements").classList.remove("show");
        document.getElementById("passwordStrength").classList.remove("show");
    }
}

function validatePassword() {
    const password = document.getElementById("password").value;
    const passwordField = document.getElementById("password");
    const submitBtn = document.getElementById("submitBtn");
    
    // Requirements
    const requirements = {
        length: password.length >= 8,
        uppercase: /[A-Z]/.test(password),
        lowercase: /[a-z]/.test(password),
        number: /\d/.test(password),
        special: /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)
    };
    
    // Update requirement indicators
    updateRequirement("lengthReq", requirements.length);
    updateRequirement("uppercaseReq", requirements.uppercase);
    updateRequirement("lowercaseReq", requirements.lowercase);
    updateRequirement("numberReq", requirements.number);
    updateRequirement("specialReq", requirements.special);
    
    // Calculate strength
    const validCount = Object.values(requirements).filter(Boolean).length;
    updatePasswordStrength(validCount);
    
    // Check if all requirements are met
    const allValid = Object.values(requirements).every(Boolean);
    
    // Update password field styling
    if (password.length > 0) {
        if (allValid) {
            passwordField.classList.remove("invalid");
            passwordField.classList.add("valid");
        } else {
            passwordField.classList.remove("valid");
            passwordField.classList.add("invalid");
        }
    } else {
        passwordField.classList.remove("valid", "invalid");
    }
    
    // Enable/disable submit button
    submitBtn.disabled = !allValid;
    submitBtn.style.opacity = allValid ? "1" : "0.6";
    submitBtn.style.cursor = allValid ? "pointer" : "not-allowed";
    
    return allValid;
}

function updateRequirement(elementId, isValid) {
    const element = document.getElementById(elementId);
    const icon = element.querySelector(".requirement-icon");
    
    if (isValid) {
        element.classList.remove("invalid");
        element.classList.add("valid");
        icon.textContent = "✓";
    } else {
        element.classList.remove("valid");
        element.classList.add("invalid");
        icon.textContent = "✗";
    }
}

function updatePasswordStrength(validCount) {
    const strengthBar = document.getElementById("strengthBar");
    
    const strengthLevels = [
        { width: "0%", class: "" },
        { width: "20%", class: "strength-weak" },
        { width: "40%", class: "strength-weak" },
        { width: "60%", class: "strength-fair" },
        { width: "80%", class: "strength-good" },
        { width: "100%", class: "strength-strong" }
    ];
    
    const level = strengthLevels[validCount];
    strengthBar.style.width = level.width;
    strengthBar.className = "strength-bar " + level.class;
}

function validateForm() {
    const isPasswordValid = validatePassword();
    
    if (!isPasswordValid) {
        alert("Please ensure your password meets all requirements before submitting.");
        document.getElementById("password").focus();
        return false;
    }
    
    return true;
}

// Initialize validation on page load
document.addEventListener("DOMContentLoaded", function() {
    const passwordField = document.getElementById("password");
    if (passwordField.value) {
        validatePassword();
    }
});
</script>
</body>
</html>
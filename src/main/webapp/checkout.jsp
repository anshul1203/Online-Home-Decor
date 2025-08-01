<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Vibes - Thank You</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* Thank You Page Specific Styles */
        .thank-you-section {
            padding: 100px 0;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .thank-you-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 20px;
            text-align: center;
        }

        .thank-you-icon {
            width: 120px;
            height: 120px;
            background-color: #27ae60;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            animation: checkmarkAnimation 0.8s ease-out;
        }

        .thank-you-icon::before {
            content: "✓";
            color: white;
            font-size: 60px;
            font-weight: bold;
        }

        .thank-you-title {
            font-size: 3rem;
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 20px;
            animation: fadeInUp 1s ease-out 0.2s both;
        }

        .thank-you-subtitle {
            font-size: 1.3rem;
            color: #e74c3c;
            margin-bottom: 30px;
            animation: fadeInUp 1s ease-out 0.4s both;
        }

        .thank-you-message {
            font-size: 1.1rem;
            color: #6c757d;
            margin-bottom: 40px;
            line-height: 1.6;
            animation: fadeInUp 1s ease-out 0.6s both;
        }

        .order-details-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            margin-bottom: 40px;
            animation: fadeInUp 1s ease-out 0.8s both;
        }

        .order-number {
            font-size: 1.2rem;
            color: #2c3e50;
            margin-bottom: 15px;
        }

        .order-number strong {
            color: #e74c3c;
            font-size: 1.3rem;
        }

        .delivery-info {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
        }

        .delivery-info h4 {
            color: #2c3e50;
            margin-bottom: 10px;
            font-size: 1.1rem;
        }

        .delivery-info p {
            color: #6c757d;
            margin: 5px 0;
            font-size: 0.95rem;
        }

        .action-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
            animation: fadeInUp 1s ease-out 1s both;
        }

        .btn-track {
            background-color: #3498db;
            color: white;
        }

        .btn-track:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
        }

        .btn-continue {
            background-color: #e74c3c;
            color: white;
        }

        .btn-continue:hover {
            background-color: #c0392b;
            transform: translateY(-2px);
        }

        .contact-support {
            margin-top: 40px;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 10px;
            animation: fadeInUp 1s ease-out 1.2s both;
        }

        .contact-support h4 {
            color: #2c3e50;
            margin-bottom: 10px;
        }

        .contact-support p {
            color: #6c757d;
            margin-bottom: 15px;
        }

        .support-links {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .support-link {
            color: #e74c3c;
            text-decoration: none;
            font-weight: 500;
            padding: 5px 10px;
            border-radius: 5px;
            transition: all 0.3s ease;
        }

        .support-link:hover {
            background-color: #e74c3c;
            color: white;
        }

        /* Animations */
        @keyframes checkmarkAnimation {
            0% {
                transform: scale(0);
                opacity: 0;
            }
            50% {
                transform: scale(1.2);
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive Design */
        @media screen and (max-width: 768px) {
            .thank-you-section {
                padding: 60px 0;
            }
            
            .thank-you-title {
                font-size: 2.2rem;
            }
            
            .thank-you-subtitle {
                font-size: 1.1rem;
            }
            
            .thank-you-message {
                font-size: 1rem;
            }
            
            .order-details-card {
                padding: 20px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                max-width: 250px;
            }
        }

        @media screen and (max-width: 480px) {
            .thank-you-icon {
                width: 100px;
                height: 100px;
            }
            
            .thank-you-icon::before {
                font-size: 50px;
            }
            
            .thank-you-title {
                font-size: 1.8rem;
            }
            
            .order-details-card {
                margin: 0 10px 40px;
            }
            
            .support-links {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <%@include file="component/navbar.jsp"%>
    
    <section class="thank-you-section">
        <div class="thank-you-container">
            <!-- Success Icon -->
            <div class="thank-you-icon"></div>
            
            <!-- Main Message -->
            <h1 class="thank-you-title">Thank You!</h1>
            <h2 class="thank-you-subtitle">Your order has been successfully placed</h2>
            <p class="thank-you-message">
                We appreciate your business and trust in Home Vibes. Your order is being processed 
                and you'll receive a confirmation email shortly with all the details.
            </p>
            
            <!-- Order Details Card -->
            <div class="order-details-card">
                <div class="order-number">
                    <strong>Ordered Successfully !</strong>
                </div>
                
                <div class="delivery-info">
                    <h4>🚚 Delivery Information</h4>
                    <p><strong>Estimated Delivery:</strong> 3-5 Business Days</p>
                    <p><strong>Delivery Address:</strong> Will deliver on your  registered address</p>
                    <p><strong>Payment Method:</strong> Successfully processed</p>
                </div>
                
                <div class="delivery-info">
                    <h4>📧 What's Next?</h4>
                    <p>• Order confirmation email sent to your registered email</p>
                    <p>• Tracking information will be shared once shipped</p>
                    <p>• SMS updates for delivery status</p>
                </div>
            </div>
            
            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="#" class="btn btn-track">Track Your Order</a>
                <a href="index.jsp" class="btn btn-continue">Continue Shopping</a>
            </div>
            
            <!-- Contact Support -->
            <div class="contact-support">
                <h4>Need Help?</h4>
                <p>Our customer support team is here to assist you with any questions or concerns.</p>
                <div class="support-links">
                    <a href="#" class="support-link">Contact Support</a>
                    <a href="#" class="support-link">FAQ</a>
                    <a href="#" class="support-link">Return Policy</a>
                </div>
            </div>
        </div>
    </section>
    
    <%@include file="component/footer.jsp"%>
</body>
</html>
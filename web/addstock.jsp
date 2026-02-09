<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Add Product | Inventory Manager</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0, user-scalable=yes">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ======== Reset & Base Styling ======== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        :root {
            --primary-color: #4e54c8;
            --secondary-color: #8f94fb;
            --dark-bg: #141E30;
            --darker-bg: #243B55;
            --light-text: #ffffff;
            --card-bg: rgba(255, 255, 255, 0.15);
            --accent-color: #ff6f61;
            --success-color: #4CAF50;
            --text-light: #d6d6d6;
            --warning-color: #ff9800;
            --danger-color: #f44336;
        }

        html, body {
            height: 100%;
        }

        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: radial-gradient(circle at top left, var(--dark-bg), var(--darker-bg));
            position: relative;
            overflow-x: hidden;
            color: var(--light-text);
        }

        /* Background blobs */
        body::before, body::after {
            content: "";
            position: fixed;
            border-radius: 50%;
            filter: blur(120px);
            opacity: 0.6;
            animation: float 8s infinite alternate;
            z-index: 0;
        }

        body::before {
            width: min(400px, 40vw);
            height: min(400px, 40vw);
            background: var(--primary-color);
            top: -5%;
            left: -5%;
        }

        body::after {
            width: min(350px, 35vw);
            height: min(350px, 35vw);
            background: var(--secondary-color);
            bottom: -5%;
            right: -5%;
        }

        @keyframes float {
            0% { transform: translateY(0px) scale(1); }
            100% { transform: translateY(-20px) scale(1.05); }
        }

        /* ======== Header Styles ======== */
        header {
            background: rgba(20, 30, 48, 0.85);
            backdrop-filter: blur(15px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
            width: 100%;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            color: white;
            font-weight: 700;
            font-size: 1.4rem;
            text-decoration: none;
        }

        .logo-icon {
            color: var(--secondary-color);
            font-size: 1.8rem;
        }

        .logo-text {
            background: linear-gradient(135deg, var(--light-text), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 2rem;
            align-items: center;
        }

        nav a {
            color: #eaeaea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }

        nav a:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        .nav-cta {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            padding: 8px 18px;
            border-radius: 8px;
            color: white !important;
        }

        .nav-cta:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(143, 148, 251, 0.4);
        }

        .mobile-toggle {
            display: none;
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
        }

        /* ======== Main Content ======== */
        main {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            padding: 2rem;
            position: relative;
            z-index: 1;
            width: 100%;
        }

        /* ======== Page Header ======== */
        .page-header {
            text-align: center;
            margin-bottom: 2.5rem;
            padding: 0 1rem;
            width: 100%;
            max-width: 900px;
        }

        .page-header h1 {
            font-size: 2.8rem;
            color: #fff;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header p {
            color: #d6d6d6;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* ======== Form Container ======== */
        .form-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            padding: 2.5rem;
            width: min(100%, 800px);
            color: #fff;
            z-index: 2;
            margin-bottom: 2rem;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            position: relative;
        }

        .form-container::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border-radius: 15px 15px 0 0;
        }

        .form-title {
            color: #fff;
            font-size: 2rem;
            margin-bottom: 2rem;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            background: linear-gradient(135deg, var(--light-text), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .form-title i {
            color: var(--secondary-color);
        }

        /* ======== Form Styling ======== */
        .recipe-form {
            width: 100%;
        }

        .form-group {
            margin-bottom: 2rem;
        }

        .form-group label {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 0.8rem;
            font-weight: 600;
            font-size: 1.1rem;
            color: var(--light-text);
        }

        .form-group label i {
            color: var(--secondary-color);
            font-size: 1.2rem;
            width: 24px;
        }

        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 14px 18px;
            border: none;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.1);
            font-size: 1rem;
            outline: none;
            transition: all 0.3s ease;
            color: var(--light-text);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .form-group input[type="number"] {
            width: 250px;
        }

        .form-group textarea {
            min-height: 150px;
            resize: vertical;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            background: rgba(255, 255, 255, 0.15);
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 3px rgba(143, 148, 251, 0.2);
        }

        .form-group input::placeholder,
        .form-group textarea::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        /* ======== Form Info Text ======== */
        .form-input-info {
            font-size: 0.9rem;
            color: var(--text-light);
            margin-top: 0.8rem;
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 12px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 6px;
            border-left: 3px solid var(--secondary-color);
        }

        .form-input-info i {
            color: var(--secondary-color);
            font-size: 0.9rem;
        }

        /* ======== Form Sections ======== */
        .form-section {
            margin-bottom: 2.5rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .form-section:last-of-type {
            border-bottom: none;
            margin-bottom: 1.5rem;
        }

        .section-title {
            color: var(--light-text);
            font-size: 1.3rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 0.8rem;
            border-bottom: 2px solid rgba(143, 148, 251, 0.3);
        }

        .section-title i {
            color: var(--secondary-color);
            font-size: 1.2rem;
        }

        /* ======== Price Fields Layout ======== */
        .price-fields {
            display: flex;
            gap: 2rem;
            flex-wrap: wrap;
        }

        .price-field {
            flex: 1;
            min-width: 250px;
        }

        /* ======== Form Buttons ======== */
        .form-buttons {
            display: flex;
            gap: 1.5rem;
            margin-top: 3rem;
            flex-wrap: wrap;
        }

        .submit-btn {
            flex: 2;
            padding: 16px 32px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            min-width: 200px;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(78, 84, 200, 0.4);
        }

        .submit-btn:active {
            transform: translateY(-1px);
        }

        .cancel-btn {
            flex: 1;
            padding: 16px 32px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            min-width: 150px;
        }

        .cancel-btn:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-3px);
        }

        .cancel-btn:active {
            transform: translateY(-1px);
        }

        /* ======== Footer Styles ======== */
        footer {
            background: rgba(20, 30, 48, 0.9);
            backdrop-filter: blur(15px);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding: 2rem 1.5rem;
            color: #d6d6d6;
            z-index: 100;
            width: 100%;
            margin-top: auto;
        }

        .footer-content {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            gap: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-section {
            flex: 1;
            min-width: 250px;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 1rem;
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
            text-decoration: none;
        }

        .footer-logo i {
            color: var(--secondary-color);
        }

        .footer-about {
            font-size: 0.9rem;
            line-height: 1.5;
        }

        .footer-heading {
            color: white;
            margin-bottom: 1.2rem;
            font-size: 1.1rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .footer-heading i {
            color: var(--secondary-color);
            font-size: 1.2rem;
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 0.7rem;
        }

        .footer-links a {
            color: #d6d6d6;
            text-decoration: none;
            transition: color 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .footer-links a:hover {
            color: var(--secondary-color);
        }

        .footer-contact p {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 0.8rem;
            font-size: 0.9rem;
        }

        .social-icons {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
        }

        .social-icons a {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-decoration: none;
            transition: all 0.3s;
        }

        .social-icons a:hover {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            transform: translateY(-3px);
        }

        .footer-bottom {
            text-align: center;
            padding: 1.5rem 1rem 0;
            margin-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.9rem;
            color: #aaa;
            width: 100%;
            max-width: 1200px;
            margin-left: auto;
            margin-right: auto;
        }

        .footer-bottom a {
            color: var(--secondary-color);
            text-decoration: none;
            margin: 0 0.5rem;
        }

        .footer-bottom a:hover {
            text-decoration: underline;
        }

        /* ======== Responsive Design ======== */
        @media (max-width: 768px) {
            header {
                padding: 1rem;
                flex-wrap: wrap;
            }
            
            .logo {
                font-size: 1.2rem;
            }
            
            nav {
                display: none;
                width: 100%;
                order: 3;
                margin-top: 1rem;
            }
            
            nav.active {
                display: block;
            }
            
            nav ul {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
            
            .mobile-toggle {
                display: block;
            }
            
            .page-header h1 {
                font-size: 2.2rem;
            }
            
            .form-container {
                padding: 1.8rem 1.5rem;
                margin: 1rem;
            }
            
            .form-title {
                font-size: 1.7rem;
            }
            
            .price-fields {
                flex-direction: column;
                gap: 1.5rem;
            }
            
            .form-group input[type="number"] {
                width: 100%;
            }
            
            .form-buttons {
                flex-direction: column;
            }
            
            .submit-btn, .cancel-btn {
                width: 100%;
                min-width: auto;
            }
        }

        @media (max-width: 480px) {
            body::before, body::after {
                display: none;
            }
            
            .page-header h1 {
                font-size: 1.8rem;
            }
            
            .form-container {
                padding: 1.5rem 1.2rem;
            }
            
            .form-title {
                font-size: 1.5rem;
                flex-direction: column;
                gap: 8px;
            }
            
            footer {
                padding: 1.5rem 1rem;
            }
            
            .footer-content {
                flex-direction: column;
                gap: 2rem;
            }
            
            .mobile-toggle {
                font-size: 1.3rem;
            }
        }

        /* ======== Success Toast ======== */
        .toast-notification {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: rgba(20, 30, 48, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid var(--success-color);
            border-radius: 8px;
            padding: 12px 20px;
            color: white;
            display: flex;
            align-items: center;
            gap: 10px;
            z-index: 1000;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
            animation: slideIn 0.3s ease;
        }

        @keyframes slideIn {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        @keyframes slideOut {
            from { transform: translateX(0); opacity: 1; }
            to { transform: translateX(100%); opacity: 0; }
        }

        .toast-notification i {
            color: var(--success-color);
        }

        /* ======== Loading Spinner ======== */
        .spinner {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <header>
        <a href="#" class="logo">
            <i class="fas fa-boxes logo-icon"></i>
            <span class="logo-text">Inventory Manager</span>
        </a>
        
        <button class="mobile-toggle" id="mobileToggle">
            <i class="fas fa-bars"></i>
        </button>
        
        <nav id="mainNav">
            <ul>
                <li><a href="home.jsp"><i class="fas fa-home"></i> Home</a></li>
                <li><a href="mystock.jsp"><i class="fas fa-box"></i> My Products</a></li>
                <li><a href="viewstock.jsp"><i class="fas fa-eye"></i> Browse</a></li>
                <li><a href="addstock.jsp" class="nav-cta"><i class="fas fa-plus-circle"></i> Add Stock</a></li>
            </ul>
        </nav>
    </header>

    <!-- Main Content -->
    <main>
        <div class="page-header">
            <h1>Add New Product</h1>
            <p>Add a new product to your inventory. Fill in the details below to get started.</p>
        </div>

        <div class="form-container">
            <h2 class="form-title">
                <i class="fas fa-plus-circle"></i>
                Product Details
            </h2>

            <form class="recipe-form" action="rec_conf" method="POST">
                <div class="form-section">
                    <h3 class="section-title">
                        <i class="fa-solid fa-box"></i>
                        Basic Information
                    </h3>
                    
                    <div class="form-group">
                        <label for="name">
                            <i class="fa-solid fa-box"></i>
                            Product Name
                        </label>
                        <input type="text" id="name" name="product_name" placeholder="Enter Product Name (e.g., Premium T-Shirt)" required>
                        <div class="form-input-info">
                            <i class="fas fa-info-circle"></i>
                            Give a descriptive and clear product name
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="category">
                            <i class="fas fa-tags"></i>
                            Category
                        </label>
                        <input type="text" id="category" name="Categoryy" placeholder="Enter category (e.g., Clothing, Electronics, Beauty, etc.)" required>
                        <div class="form-input-info">
                            <i class="fas fa-info-circle"></i>
                            Choose a category to help organize your products
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h3 class="section-title">
                        <i class="fas fa-list-ol"></i>
                        Quantity
                    </h3>
                    
                    <div class="form-group">
                        <label for="quantity">
                            <i class="fas fa-list-ol"></i>
                            Stock Quantity
                        </label>
                        <input type="number" id="quantity" name="quantity" placeholder="Enter Quantity (e.g., 100)" required min="0">
                        <div class="form-input-info">
                            <i class="fas fa-info-circle"></i>
                            Enter the current stock quantity available
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h3 class="section-title">
                        <i class="fa-sharp fa-solid fa-bars-progress"></i>
                        Pricing Information
                    </h3>
                    
                    <div class="price-fields">
                        <div class="price-field">
                            <div class="form-group">
                                <label for="purchase_price">                        
                                    <i class="fas fa-dollar-sign"></i>
                                    Purchase Price
                                </label>
                                <input type="number" id="purchase_price" name="purchase_price" placeholder="Enter Purchase Price" required min="0" step="0.01">
                                <div class="form-input-info">
                                    <i class="fas fa-info-circle"></i>
                                    Enter the cost price of the product
                                </div>                  
                            </div>
                        </div>
                        
                        <div class="price-field">
                            <div class="form-group">
                                <label for="selling_price">                        
                                    <i class="fas fa-dollar-sign"></i>
                                    Selling Price
                                </label>
                                <input type="number" id="selling_price" name="selling_price" placeholder="Enter Selling Price" required min="0" step="0.01">
                                <div class="form-input-info">
                                    <i class="fas fa-info-circle"></i>
                                    Enter the retail price of the product
                                </div>                  
                            </div>
                        </div>
                    </div>
                </div>

                <div class="form-buttons">
                    <button type="submit" class="submit-btn" id="submitBtn">
                        <i class="fas fa-save"></i>
                        Save Product
                    </button>
                    <a href="home.jsp" class="cancel-btn">
                        <i class="fas fa-times"></i>
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </main>

    <!-- Footer Section -->
    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <a href="index.html" class="footer-logo">
                    <i class="fas fa-boxes"></i>
                    <span>Inventory Manager</span>
                </a>
                <p class="footer-about">
                    Inventory Manager is your ultimate inventory management companion. Track, manage, and optimize your stock with ease.
                </p>
                <div class="social-icons">
                    <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                    <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-heading"><i class="fas fa-link"></i> Quick Links</h3>
                <ul class="footer-links">
                    <li><a href="home.jsp"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="mystock.jsp"><i class="fas fa-box"></i> My Products</a></li>
                    <li><a href="viewstock.jsp"><i class="fas fa-eye"></i> Browse Products</a></li>
                    <li><a href="addstock.jsp"><i class="fas fa-plus-circle"></i> Add New Product</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-heading"><i class="fas fa-building"></i> Contact Us</h3>
                <div class="footer-contact">
                    <p><i class="fas fa-map-marker-alt"></i> 123 Business St, City, Country</p>
                    <p><i class="fas fa-phone"></i> +1 (234) 567-890</p>
                    <p><i class="fas fa-envelope"></i> support@inventorymanager.com</p>
                    <p><i class="fas fa-clock"></i> Mon-Fri: 9AM-6PM</p>
                </div>
            </div>
        </div>
        
        <div class="footer-bottom">
            <p>&copy; <span id="currentYear"></span> Inventory Manager. All rights reserved. | 
                <a href="#">Privacy Policy</a> | 
                <a href="#">Terms of Service</a> | 
                <a href="#">Cookie Policy</a>
            </p>
            <p>Made with <i class="fas fa-heart" style="color:var(--secondary-color);"></i> for inventory management</p>
        </div>
    </footer>

    <script>
        // Set current year in footer
        document.getElementById('currentYear').textContent = new Date().getFullYear();

        // Mobile navigation toggle
        const mobileToggle = document.getElementById('mobileToggle');
        const mainNav = document.getElementById('mainNav');
        
        mobileToggle.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            const icon = mobileToggle.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
        });
        
        // Close mobile menu when clicking outside
        document.addEventListener('click', (e) => {
            if (!mainNav.contains(e.target) && !mobileToggle.contains(e.target)) {
                mainNav.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            }
        });

        // Close mobile menu when clicking a link
        document.querySelectorAll('nav a').forEach(link => {
            link.addEventListener('click', () => {
                mainNav.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            });
        });
        
        // Form validation and enhancement
        const recipeForm = document.querySelector('.recipe-form');
        const submitBtn = document.getElementById('submitBtn');
        
        recipeForm.addEventListener('submit', function(e) {
            // Basic validation
            const name = document.getElementById('name').value.trim();
            const category = document.getElementById('category').value.trim();
            const quantity = document.getElementById('quantity').value.trim();
            const purchasePrice = document.getElementById('purchase_price').value.trim();
            const sellingPrice = document.getElementById('selling_price').value.trim();
            
            if (!name || !category || !quantity || !purchasePrice || !sellingPrice) {
                e.preventDefault();
                showToast('Please fill in all required fields.', 'error');
                return;
            }

            if (name.length < 2) {
                e.preventDefault();
                showToast('Product name must be at least 2 characters long.', 'error');
                document.getElementById('name').focus();
                return;
            }

            if (parseFloat(purchasePrice) < 0 || parseFloat(sellingPrice) < 0) {
                e.preventDefault();
                showToast('Prices cannot be negative.', 'error');
                return;
            }

            if (parseInt(quantity) < 0) {
                e.preventDefault();
                showToast('Quantity cannot be negative.', 'error');
                document.getElementById('quantity').focus();
                return;
            }

            // Show loading state
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<div class="spinner"></div> Saving Product...';
            submitBtn.disabled = true;
            
            // Reset button after 3 seconds (in case form submission fails)
            setTimeout(() => {
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
            }, 3000);
        });
        
        // Toast notification function
        function showToast(message, type = 'success') {
            // Remove existing toast if any
            const existingToast = document.querySelector('.toast-notification');
            if (existingToast) existingToast.remove();
            
            // Create toast element
            const toast = document.createElement('div');
            toast.className = 'toast-notification';
            
            const icon = type === 'error' ? 'fa-exclamation-circle' : 'fa-check-circle';
            const color = type === 'error' ? 'var(--danger-color)' : 'var(--success-color)';
            
            toast.innerHTML = `
                <i class="fas ${icon}"></i>
                <span>${message}</span>
            `;
            
            // Style the toast
            toast.style.borderColor = color;
            toast.querySelector('i').style.color = color;
            
            document.body.appendChild(toast);
            
            // Remove toast after 3 seconds
            setTimeout(() => {
                toast.style.animation = 'slideOut 0.3s ease';
                setTimeout(() => {
                    if (toast.parentNode) {
                        toast.parentNode.removeChild(toast);
                    }
                }, 300);
            }, 3000);
        }
        
        // Auto-focus on product name field when page loads
        document.addEventListener('DOMContentLoaded', function() {
            const nameInput = document.getElementById('name');
            if (nameInput) {
                nameInput.focus();
            }
            
            // Responsive adjustments
            window.addEventListener('resize', function() {
                if (window.innerWidth > 768) {
                    mainNav.classList.remove('active');
                    const icon = mobileToggle.querySelector('i');
                    icon.classList.add('fa-bars');
                    icon.classList.remove('fa-times');
                }
            });
        });

        // Price validation - selling price should be >= purchase price
        const purchasePriceInput = document.getElementById('purchase_price');
        const sellingPriceInput = document.getElementById('selling_price');
        
        function validatePrices() {
            const purchasePrice = parseFloat(purchasePriceInput.value);
            const sellingPrice = parseFloat(sellingPriceInput.value);
            
            if (purchasePrice > 0 && sellingPrice > 0 && sellingPrice < purchasePrice) {
                showToast('Selling price should be higher than purchase price for profit.', 'error');
                sellingPriceInput.style.borderColor = 'var(--danger-color)';
            } else {
                sellingPriceInput.style.borderColor = '';
            }
        }
        
        purchasePriceInput.addEventListener('blur', validatePrices);
        sellingPriceInput.addEventListener('blur', validatePrices);
    </script>
</body>
</html>
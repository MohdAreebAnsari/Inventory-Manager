<%@ page import="java.sql.*" %>
<%@ page import="DB.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Stocks | Inventory Manager</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
            --warning-color: #FF9800;
            --danger-color: #f44336;
            --info-color: #2196F3;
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
            background: rgba(20, 30, 48, 0.95);
            backdrop-filter: blur(15px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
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

        /* ======== Dropdown Styles ======== */
        .dropdown {
            position: relative;
            display: inline-block;
        }

        .dropbtn {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: white;
            padding: 10px 16px;
            font-size: 1.2rem;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
        }

        .dropbtn:hover {
            background: rgba(143, 148, 251, 0.2);
            color: var(--secondary-color);
            border-color: rgba(143, 148, 251, 0.4);
            transform: translateY(-2px);
        }

        .dropdown-content {
            display: none;
            position: absolute;
            right: 0;
            background: rgba(20, 30, 48, 0.95);
            backdrop-filter: blur(15px);
            min-width: 180px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            z-index: 1000;
            overflow: hidden;
        }

        .dropdown-content a {
            color: #eaeaea;
            padding: 12px 16px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .dropdown-content a:last-child {
            border-bottom: none;
        }

        .dropdown-content a:hover {
            background: rgba(143, 148, 251, 0.15);
            color: var(--secondary-color);
            padding-left: 20px;
        }

        .dropdown-content a i {
            width: 20px;
            text-align: center;
        }

        .dropdown:hover .dropdown-content {
            display: block;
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
            margin-top: 80px;
            margin-bottom: 60px;
        }

        /* ======== Page Header ======== */
        .page-header {
            text-align: center;
            margin-bottom: 2rem;
            padding: 0 1rem;
            width: 100%;
        }

        .page-header h1 {
            font-size: 2.5rem;
            color: #fff;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .page-header p {
            color: #d6d6d6;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* ======== Time Filter ======== */
        .time-filter {
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 18px;
            padding: 1.5rem 2rem;
            margin-bottom: 2rem;
            width: 100%;
            max-width: 900px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
        }

        .filter-title {
            color: #fff;
            font-size: 1.3rem;
            margin-bottom: 1.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .filter-title i {
            color: var(--secondary-color);
        }

        .filter-buttons {
            display: flex;
            justify-content: center;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            color: #d6d6d6;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .filter-btn:hover, .filter-btn.active {
            background: rgba(143, 148, 251, 0.2);
            color: var(--secondary-color);
            border-color: var(--secondary-color);
            transform: translateY(-2px);
        }
        
        /* ======== Products Container ======== */
        .products-container {
            width: 100%;
            max-width: 900px;
            margin-bottom: 2rem;
        }

        /* ======== Product Card ======== */
        .product-card {
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 18px;
            padding: 2rem;
            margin-bottom: 1.5rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            position: relative;
            overflow: hidden;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.4);
            border-color: rgba(143, 148, 251, 0.4);
        }

        .product-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            background-size: 200% 100%;
            animation: gradientFlow 3s ease infinite;
        }

        @keyframes gradientFlow {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .product-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .product-title-section {
            flex: 1;
        }

        .product-title {
            font-size: 1.5rem;
            color: var(--secondary-color);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .product-category {
            color: #d6d6d6;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .product-category i {
            color: var(--secondary-color);
            font-size: 0.8rem;
        }

        .product-badge {
            background: rgba(143, 148, 251, 0.2);
            color: var(--secondary-color);
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 6px;
            border: 1px solid rgba(143, 148, 251, 0.4);
            min-width: 120px;
            justify-content: center;
        }

        .product-badge i {
            font-size: 0.8rem;
        }

        .product-content {
            margin-bottom: 1.5rem;
        }

        .product-section {
            margin-bottom: 1.5rem;
        }

        .section-title {
            color: #fff;
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.8rem;
            display: flex;
            align-items: center;
            gap: 8px;
            padding-bottom: 0.5rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .section-title i {
            color: var(--secondary-color);
            font-size: 1rem;
        }

        .specifications-list {
            list-style-type: none;
            padding-left: 0;
        }

        .specifications-list li {
            padding: 6px 0;
            color: #eaeaea;
            font-size: 0.95rem;
            position: relative;
            padding-left: 25px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .specifications-list li:before {
            content: "?";
            color: var(--secondary-color);
            position: absolute;
            left: 10px;
            font-size: 1rem;
            font-weight: bold;
        }

        .description-list {
            list-style-type: none;
            padding-left: 25px;
            color: #eaeaea;
            font-size: 0.95rem;
        }

        .description-list li {
            margin-bottom: 0.5rem;
            padding-left: 0;
            position: relative;
        }

        .description-list li:before {
            content: "?";
            color: var(--secondary-color);
            position: absolute;
            left: -15px;
            font-size: 1.2rem;
        }

        .product-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1.5rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            flex-wrap: wrap;
            gap: 1rem;
        }

        .product-id {
            color: #d6d6d6;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .product-id i {
            color: var(--secondary-color);
            font-size: 0.9rem;
        }

        .product-actions {
            display: flex;
            gap: 0.8rem;
        }

        .action-btn {
            padding: 8px 16px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
            backdrop-filter: blur(10px);
        }

        .edit-btn {
            background: rgba(78, 84, 200, 0.2);
            color: var(--secondary-color);
            border: 1px solid rgba(78, 84, 200, 0.4);
        }

        .edit-btn:hover {
            background: rgba(78, 84, 200, 0.3);
            transform: translateY(-2px);
        }

        .delete-btn {
            background: rgba(244, 67, 54, 0.2);
            color: var(--danger-color);
            border: 1px solid rgba(244, 67, 54, 0.4);
        }

        .delete-btn:hover {
            background: rgba(244, 67, 54, 0.3);
            transform: translateY(-2px);
        }

        /* ======== No Products Message ======== */
        .no-products {
            text-align: center;
            padding: 3rem;
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border-radius: 18px;
            border: 2px dashed rgba(143, 148, 251, 0.4);
            margin-bottom: 2rem;
        }

        .no-products i {
            font-size: 3rem;
            color: var(--secondary-color);
            margin-bottom: 1rem;
            opacity: 0.7;
        }

        .no-products h3 {
            color: white;
            margin-bottom: 0.5rem;
            font-size: 1.5rem;
        }

        .no-products p {
            color: #d6d6d6;
            margin-bottom: 1.5rem;
            font-size: 1rem;
        }

        /* ======== View All Button ======== */
        .view-all-container {
            text-align: center;
            margin-top: 2rem;
        }

        .view-all-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 12px 25px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .view-all-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(78, 84, 200, 0.4);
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
        /* Toast Notification */
        .toast-notification {
            position: fixed;
            bottom: 100px;
            right: 20px;
            background: rgba(20, 30, 48, 0.95);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(143, 148, 251, 0.3);
            border-radius: 10px;
            padding: 12px 20px;
            color: white;
            display: flex;
            align-items: center;
            gap: 10px;
            z-index: 1002;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
            animation: slideIn 0.3s ease;
            max-width: 300px;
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
            color: var(--secondary-color);
            font-size: 1.1rem;
        }

        /* ======== Responsive Design ======== */
            /* Mobile dropdown alternative */
            .dropdown {
                display: block;
                position: fixed;
                top: 1rem;
                right: 4rem;
                z-index: 101;
            }
            
            .dropdown-content {
                position: fixed;
                top: 60px;
                right: 4rem;
                left: auto;
                min-width: 200px;
            }
            
            .dropdown.active .dropdown-content {
                display: block;
            }
        }

        @media (max-width: 480px) {
            body::before, body::after {
                display: none;
            }
            
            .page-header h1 {
                font-size: 1.8rem;
            }
            
            .product-card {
                padding: 1.2rem;
                margin: 0 0.5rem 1rem 0.5rem;
            }
            
            .product-title {
                font-size: 1.3rem;
            }
            
            .action-btn {
                padding: 8px 12px;
                font-size: 0.85rem;
            }
            
            .back-to-top {
                bottom: 70px;
                right: 15px;
                width: 40px;
                height: 40px;
                font-size: 1rem;
            }
            
            .mobile-toggle {
                font-size: 1.3rem;
            }
        }
    </style>
</head>
<body>
    <!-- Fixed Header Section -->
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
            <h1><i class="fas fa-clock"></i> My Stocks</h1>
            <p>Discover the additions of yours to your inventory.</p>
        </div>

        <!-- Time Filter -->
        <div class="time-filter">
            <h2 class="filter-title">
                <i class="fas fa-filter"></i>
                Show Products From
            </h2>
            
            <div class="filter-buttons">
                <a href="recentstock.jsp?filter=latest" class="filter-btn active">
                    <i class="fas fa-star"></i> Latest 5
                </a>
                <a href="recentstock.jsp?filter=all" class="filter-btn">
                    <i class="fas fa-history"></i> All Time
                </a>
                <a href="recentstock.jsp?filter=week" class="filter-btn">
                    <i class="fas fa-calendar-week"></i> This Week
                </a>
                <a href="recentstock.jsp?filter=month" class="filter-btn">
                    <i class="fas fa-calendar-alt"></i> This Month
                </a>
            </div>
        </div>

        <div class="products-container">
            <!-- Product Cards -->
            <div class="product-cards" id="productCards">
                <%
                    Connection con = null;
                    Statement st = null;
                    ResultSet rs = null;
                    int productCounter = 0;
                    String filter = request.getParameter("filter");
                    String query = "SELECT * FROM product ORDER BY id DESC LIMIT 5";

                    // Adjust query based on filter
                    if ("all".equals(filter)) {
                        query = "SELECT * FROM product ORDER BY id DESC";
                    } else if ("week".equals(filter)) {
                        query = "SELECT * FROM product ORDER BY id DESC LIMIT 10";
                    } else if ("month".equals(filter)) {
                        query = "SELECT * FROM product ORDER BY id DESC LIMIT 15";
                    }

                    try {
                        DBConnection db = new DBConnection();
                        con = db.con; 
                        st = con.createStatement();
                        rs = st.executeQuery(query);

                        while(rs.next()) {
                            productCounter++;
                %>
                <div class="product-card">
                    <div class="product-header">
                        <div class="product-title-section">
                            <h2 class="product-title">
                                <i class="fas fa-box"></i>
                                <%= rs.getString("product_name") %>
                            </h2>
                            <div class="product-category">
                                <i class="fas fa-folder"></i>
                                <%= rs.getString("Categoryy") != null ? rs.getString("Categoryy") : "Uncategorized" %>
                            </div>
                            <div class="product-category">
                                <i class="fas fa-list-ol"></i>
                                <%= rs.getString("quantity") != null ? rs.getString("quantity") : "Uncategorized" %>
                            </div>
                        </div>
                        <div class="product-badge">
                            <i class="fas fa-clock"></i>
                            <% if (productCounter == 1) { %>Newest<% } else if (productCounter <= 3) { %>Recent<% } else { %>Added<% } %>
                        </div>
                    </div>
                    
                    <div class="product-content">
                        <div class="product-section">
                            <h3 class="section-title">
                                <i class="fas fa-dollar-sign"></i>
                                Purchase Price
                            </h3>
                            <ul class="specifications-list">
                                <%
                                    String specifications = rs.getString("purchase_price");
                                    if (specifications != null && !specifications.isEmpty()) {
                                        String[] specList = specifications.split("[,\\n]");
                                        for (String item : specList) {
                                            item = item.trim();
                                            if (!item.isEmpty()) {
                                %>
                                <li><%= item %></li>
                                <%
                                            }
                                        }
                                    } else {
                                %>
                                <li>No price listed</li>
                                <%
                                    }
                                %>
                            </ul>
                        </div>
                        
                        <div class="product-section">
                            <h3 class="section-title">
                                <i class="fas fa-dollar-sign"></i>
                                Selling Price
                            </h3>
                            <ul class="description-list">
                                <%
                                    String description = rs.getString("selling_price");
                                    if (description != null && !description.isEmpty()) {
                                        String[] descList = description.split("[,\\n]");
                                        for (String step : descList) {
                                            step = step.trim();
                                            if (!step.isEmpty()) {
                                %>
                                <li><%= step %></li>
                                <%
                                            }
                                        }
                                    } else {
                                %>
                                <li>No price provided</li>
                                <%
                                    }
                                %>
                            </ul>
                        </div>
                    </div>
                    
                    <div class="product-footer">
                        <div class="product-id">
                            <i class="fas fa-hashtag"></i>
                            Product ID: <%= rs.getInt("id") %>
                        </div>
                        <div class="product-actions">
                            <a href="editstock.jsp?id=<%= rs.getInt("id") %>" class="action-btn edit-btn">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                            <a href="deletestock.jsp?id=<%= rs.getInt("id") %>" class="action-btn delete-btn">
                                <i class="fas fa-trash-alt"></i> Delete
                            </a>
                        </div>
                    </div>
                </div>
                <%
                        }
                        
                        if (productCounter == 0) {
                %>
                <div class="no-products">
                    <i class="fas fa-box-open"></i>
                    <h3>No Recent Products</h3>
                    <p>It looks like there are no recent products yet. Start building your inventory by adding your first product!</p>
                    <a href="addstock.jsp" class="action-btn" style="background: linear-gradient(135deg, var(--primary-color), var(--secondary-color)); color: white; padding: 12px 24px; border-radius: 8px; text-decoration: none; display: inline-flex; align-items: center; gap: 8px;">
                        <i class="fas fa-plus-circle"></i> Add New Product
                    </a>
                </div>
                <%
                        }
                    } catch(Exception e) {
                        out.println("<div class='no-products'><i class='fas fa-exclamation-triangle'></i><h3>Error Loading Products</h3><p>" + e.getMessage() + "</p></div>");
                    } finally {
                        if(rs != null) rs.close();
                        if(st != null) st.close();
                        if(con != null) con.close();
                    }
                %>
            </div>
            
            <!-- View All Products Button -->
            <div class="view-all-container">
                <a href="viewstock.jsp" class="view-all-btn">
                    <i class="fas fa-list"></i>
                    View All Products
                </a>
            </div>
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
        // Mobile navigation toggle
        const mobileToggle = document.getElementById('mobileToggle');
        const mainNav = document.getElementById('mainNav');
        const dropdownMenu = document.getElementById('dropdownMenu');
        
        mobileToggle.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            const icon = mobileToggle.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
            
            // Close dropdown if open
            dropdownMenu.classList.remove('active');
        });
        
        // Dropdown toggle for mobile
        const dropbtn = document.querySelector('.dropbtn');
        dropbtn.addEventListener('click', (e) => {
            if (window.innerWidth <= 768) {
                e.preventDefault();
                e.stopPropagation();
                dropdownMenu.classList.toggle('active');
            }
        });
        
        // Close dropdown when clicking outside
        document.addEventListener('click', (e) => {
            if (window.innerWidth <= 768) {
                if (!dropdownMenu.contains(e.target)) {
                    dropdownMenu.classList.remove('active');
                }
            }
        });
        
        // Set current year in footer
        document.getElementById('currentYear').textContent = new Date().getFullYear();
        
        // Filter button interactions
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', function(e) {
                // Remove active class from all buttons
                document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
                
                // Add active class to clicked button
                this.classList.add('active');
                
                // Show loading effect
                const productCards = document.getElementById('productCards');
                productCards.style.opacity = '0.5';
                
                // In a real application, this would reload with the filter parameter
                // For now, we'll just simulate with a toast notification
                setTimeout(() => {
                    productCards.style.opacity = '1';
                    showToast(`Showing ${this.textContent.toLowerCase()} products`);
                }, 300);
            });
        });
        
        // Update active filter button based on URL
        document.addEventListener('DOMContentLoaded', function() {
            const urlParams = new URLSearchParams(window.location.search);
            const filter = urlParams.get('filter') || 'latest';
            
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.classList.remove('active');
                const href = btn.getAttribute('href');
                if (href && href.includes(`filter=${filter}`)) {
                    btn.classList.add('active');
                }
            });
            
            // If no filter in URL, activate "latest" by default
            if (!urlParams.has('filter')) {
                document.querySelector('.filter-btn[href*="filter=latest"]').classList.add('active');
            }
        });
        
        // Toast notification function
        function showToast(message) {
            // Remove existing toast if any
            const existingToast = document.querySelector('.toast-notification');
            if (existingToast) existingToast.remove();
            
            // Create toast element
            const toast = document.createElement('div');
            toast.className = 'toast-notification';
            toast.innerHTML = `
                <i class="fas fa-check-circle"></i>
                <span>${message}</span>
            `;
            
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
        
        // Product card hover effects
        document.querySelectorAll('.product-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
        });
        
        // Responsive adjustments
        window.addEventListener('resize', function() {
            if (window.innerWidth > 768) {
                mainNav.classList.remove('active');
                dropdownMenu.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            }
        });
        
        // Back to top button
        const backToTop = document.getElementById('backToTop');
        
        window.addEventListener('scroll', () => {
            if (window.pageYOffset > 300) {
                backToTop.classList.add('visible');
            } else {
                backToTop.classList.remove('visible');
            }
        });

        backToTop.addEventListener('click', (e) => {
            e.preventDefault();
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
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

        // Initialize on page load
        window.addEventListener('load', () => {
            // Add subtle animation to product cards
            document.querySelectorAll('.product-card').forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });

        // Button hover effects enhancement
        document.querySelectorAll('.view-all-btn').forEach(btn => {
            btn.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-2px)';
            });
            
            btn.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
        });
    </script>
</body>
</html>
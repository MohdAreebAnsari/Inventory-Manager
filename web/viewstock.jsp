<%@ page import="java.sql.*" %>
<%@ page import="DB.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>All Stocks | Product House</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0, user-scalable=yes">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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

        /* ======== Welcome Banner ======== */
        .welcome-banner {
            text-align: center;
            margin-bottom: 2.5rem;
            padding: 0 1rem;
            width: 100%;
            max-width: 900px;
        }

        .welcome-banner h1 {
            font-size: 2.8rem;
            color: #fff;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .welcome-banner p {
            color: #d6d6d6;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* ======== Container Styling ======== */
        .container {
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            padding: 2.5rem;
            width: min(100%, 1200px);
            text-align: center;
            color: #fff;
            z-index: 2;
            margin-bottom: 2rem;
        }

        .container h2 {
            color: #e0e0e0;
            font-weight: 400;
            margin-bottom: 25px;
            font-size: 1.3rem;
        }

        /* View Toggle */
        .view-toggle {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin-bottom: 2rem;
            width: 100%;
            max-width: 1200px;
        }

        .toggle-btn {
            padding: 0.75rem 1.5rem;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            color: var(--light-text);
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .toggle-btn:hover {
            background: rgba(255, 255, 255, 0.15);
            border-color: var(--secondary-color);
        }

        .toggle-btn.active {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            border-color: transparent;
        }

        /* Product Cards Grid */
        .recipe-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 2rem;
            padding: 1rem;
            width: 100%;
        }

        .recipe-card {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 12px;
            padding: 2rem;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            text-align: left;
        }

        .recipe-card:hover {
            transform: translateY(-5px);
            background: rgba(255, 255, 255, 0.15);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            border-color: rgba(143, 148, 251, 0.4);
        }

        .recipe-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .recipe-id {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 0.25rem 0.75rem;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 500;
        }

        .recipe-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: var(--light-text);
            margin-bottom: 0.5rem;
        }

        .recipe-category {
            display: inline-block;
            background: rgba(255, 255, 255, 0.1);
            color: var(--secondary-color);
            padding: 0.25rem 0.75rem;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 500;
            margin-bottom: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .recipe-section {
            margin: 1.5rem 0;
        }

        .section-heading {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--secondary-color);
            margin-bottom: 0.75rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .section-heading i {
            font-size: 1rem;
        }

        .ingredients-list,
        .instructions-list {
            list-style: none;
            padding-left: 1.5rem;
        }

        .ingredients-list li,
        .instructions-list li {
            margin-bottom: 0.5rem;
            padding-left: 0.5rem;
            position: relative;
            color: var(--text-light);
            line-height: 1.5;
        }

        .ingredients-list li::before {
            content: '?';
            color: var(--secondary-color);
            font-weight: bold;
            position: absolute;
            left: -1rem;
        }

        .instructions-list li {
            counter-increment: step-counter;
            margin-bottom: 0.75rem;
            padding-left: 1.5rem;
        }

        .instructions-list li::before {
            content: counter(step-counter) '.';
            color: var(--secondary-color);
            font-weight: bold;
            position: absolute;
            left: 0;
        }

        .recipe-actions {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .action-btn {
            flex: 1;
            padding: 0.75rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.9rem;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            border: none;
            cursor: pointer;
        }

        .action-btn--edit {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
        }

        .action-btn--delete {
            background: linear-gradient(135deg, var(--accent-color), #ff8a80);
            color: white;
        }

        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        }

        /* Table View */
        .recipe-table-container {
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            padding: 2rem;
            width: 100%;
            overflow-x: auto;
            display: none;
        }

        .recipe-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            color: var(--light-text);
        }

        .recipe-table th {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            font-weight: 600;
            padding: 1rem;
            text-align: left;
            border: none;
        }

        .recipe-table th:first-child {
            border-radius: 8px 0 0 0;
        }

        .recipe-table th:last-child {
            border-radius: 0 8px 0 0;
        }

        .recipe-table td {
            padding: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--text-light);
        }

        .recipe-table tr:last-child td {
            border-bottom: none;
        }

        .recipe-table tr:hover td {
            background: rgba(255, 255, 255, 0.05);
        }

        /* No Products Message */
        .no-recipes {
            text-align: center;
            padding: 3rem;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            border: 2px dashed var(--primary-color);
            margin: 2rem auto;
            max-width: 600px;
            width: 100%;
        }

        .no-recipes-icon {
            font-size: 4rem;
            color: var(--secondary-color);
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .no-recipes h3 {
            font-size: 1.5rem;
            color: var(--light-text);
            margin-bottom: 0.5rem;
        }

        .no-recipes p {
            color: var(--text-light);
            margin-bottom: 1.5rem;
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
            
        
    </style>
</head>
<body>
    <!-- Header Section -->
    <header>
        <a href="index.jsp" class="logo">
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
        <div class="welcome-banner">
            <h1>All Products</h1>
            <p>Browse through your complete product collection. View, edit, or manage all your product creations in one place.</p>
        </div>

        <!-- View Toggle -->
        <div class="view-toggle">
            <button class="toggle-btn active" id="gridViewBtn">
                <i class="fas fa-th-large"></i> Grid View
            </button>
            <button class="toggle-btn" id="tableViewBtn">
                <i class="fas fa-table"></i> Table View
            </button>
        </div>

        <!-- Grid View -->
        <div class="container" id="gridView">
            <h2>Your Stock Collection</h2>
            
            <div class="recipe-grid">
                <%
                    Connection con = null;
                    Statement st = null;
                    ResultSet rs = null;
                    boolean hasProducts = false;

                    try {
                        DBConnection db = new DBConnection();
                        con = db.con; 
                        st = con.createStatement();
                        rs = st.executeQuery("SELECT * FROM product");

                        while(rs.next()) {
                            hasProducts = true;
                %>
                    <div class="recipe-card">
                        <div class="recipe-header">
                            <span class="recipe-id">#<%= rs.getInt("id") %></span>
                        </div>
                        
                        <h3 class="recipe-title"><%= rs.getString("product_name") %></h3>
                        <span class="recipe-category"><%= rs.getString("Categoryy") %></span>
                        <span class="recipe-quantity"><%= rs.getString("quantity") %></span>

                        <div class="recipe-section">
                            <h4 class="section-heading"><i class="fas fa-dollar-sign"></i> Purchase Price</h4>
                            <ul class="ingredients-list">
                                <%
                                    String purchase_price = rs.getString("purchase_price");
                                    if (purchase_price != null && !purchase_price.isEmpty()) {
                                        String[] ingList = purchase_price.split(",");
                                        for (String item : ingList) {
                                            item = item.trim();
                                            if (!item.isEmpty()) {
                                %>
                                <li><%= item %></li>
                                <%
                                            }
                                        }
                                    }
                                %>
                            </ul>
                        </div>

                        <div class="recipe-section">
                            <h4 class="section-heading"><i class="fas fa-dollar-sign"></i> Selling Price</h4>
                            <ol class="instructions-list">
                                <%
                                    String selling_price = rs.getString("selling_price");
                                    if (selling_price != null && !selling_price.isEmpty()) {
                                        String[] instList = selling_price.split("[,\\n]");
                                        int step = 1;
                                        for (String stepText : instList) {
                                            stepText = stepText.trim();
                                            if (!stepText.isEmpty()) {
                                %>
                                <li><%= stepText %></li>
                                <%
                                                step++;
                                            }
                                        }
                                    }
                                %>
                            </ol>
                        </div>

                        <div class="recipe-actions">
                            <a href="editstock.jsp?id=<%= rs.getInt("id") %>" class="action-btn action-btn--edit">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                            <a href="deletestock.jsp?id=<%= rs.getInt("id") %>" class="action-btn action-btn--delete">
                                <i class="fas fa-trash-alt"></i> Delete
                            </a>
                        </div>
                    </div>
                <%
                        }
                        
                        if (!hasProducts) {
                %>
                    <div class="no-recipes">
                        <div class="no-recipes-icon">
                            <i class="fas fa-utensils"></i>
                        </div>
                        <h3>No Products Found</h3>
                        <p>You haven't added any recipes yet. Start your culinary journey by adding your first recipe!</p>
                        <a href="addstock.jsp" class="action-btn action-btn--edit" style="width: auto; max-width: 200px; margin: 0 auto;">
                            <i class="fas fa-plus"></i> Add Your First Product
                        </a>
                    </div>
                <%
                        }
                    } catch(Exception e) {
                %>
                    <div class="no-recipes">
                        <div class="no-recipes-icon">
                            <i class="fas fa-exclamation-triangle"></i>
                        </div>
                        <h3>Error Loading Products</h3>
                        <p><%= e.getMessage() %></p>
                        <a href="addstock.jsp" class="action-btn action-btn--edit" style="width: auto; max-width: 200px; margin: 0 auto;">
                            <i class="fas fa-plus"></i> Add New Product
                        </a>
                    </div>
                <%
                    } finally {
                        try {
                            if(rs != null) rs.close();
                            if(st != null) st.close();
                            if(con != null) con.close();
                        } catch(Exception e) {
                            // Ignore closing errors
                        }
                    }
                %>
            </div>
        </div>

        <!-- Table View -->
        <div class="recipe-table-container" id="tableView">
            <table class="recipe-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Category and Quantity</th>
                        <th>Purchase Price</th>
                        <th>Selling Price</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection con2 = null;
                        Statement st2 = null;
                        ResultSet rs2 = null;

                        try {
                            DBConnection db = new DBConnection();
                            con2 = db.con; 
                            st2 = con2.createStatement();
                            rs2 = st2.executeQuery("SELECT * FROM product");

                            while(rs2.next()) {
                    %>
                    <tr>
                        <td><%= rs2.getInt("id") %></td>
                        <td><strong><%= rs2.getString("product_name") %></strong></td>
                        <td><span class="recipe-category" style="display: inline-block;"><%= rs2.getString("Categoryy") %></span>
                        <span class="recipe-category" style="display: inline-block;"><%= rs2.getString("quantity") %></span></td>
                        <td>
                        
                            <ul class="ingredients-list" style="padding-left: 1rem; margin: 0;">
                                <%
                                    String purchase_price = rs2.getString("purchase_price");
                                    if (purchase_price != null && !purchase_price.isEmpty()) {
                                        String[] ingList2 = purchase_price.split(",");
                                        for (String item : ingList2) {
                                            item = item.trim();
                                            if (!item.isEmpty()) {
                                %>
                                <li style="margin-bottom: 0.25rem;"><%= item %></li>
                                <%
                                            }
                                        }
                                    }
                                %>
                            </ul>
                        </td>
                        <td>
                            <ol class="instructions-list" style="padding-left: 1.5rem; margin: 0;">
                                <%
                                    String selling_price = rs2.getString("selling_price");
                                    if (selling_price != null && !selling_price.isEmpty()) {
                                        String[] instList2 = selling_price.split("[,\\n]");
                                        int step = 1;
                                        for (String stepText : instList2) {
                                            stepText = stepText.trim();
                                            if (!stepText.isEmpty()) {
                                %>
                                <li style="margin-bottom: 0.25rem;"><%= stepText %></li>
                                <%
                                                step++;
                                            }
                                        }
                                    }
                                %>
                            </ol>
                        </td>
                        <td>
                            <div style="display: flex; gap: 0.5rem;">
                                <a href="editstock.jsp?id=<%= rs2.getInt("id") %>" class="action-btn action-btn--edit" style="padding: 0.5rem; font-size: 0.8rem;">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="deletestock.jsp?id=<%= rs2.getInt("id") %>" class="action-btn action-btn--delete" style="padding: 0.5rem; font-size: 0.8rem;">
                                    <i class="fas fa-trash-alt"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                    <%
                            }
                        } catch(Exception e) {
                    %>
                    <tr>
                        <td colspan="6" style="text-align: center; padding: 2rem; color: var(--secondary-color);">
                            <i class="fas fa-exclamation-triangle"></i> Error: <%= e.getMessage() %>
                        </td>
                    </tr>
                    <%
                        } finally {
                            try {
                                if(rs2 != null) rs2.close();
                                if(st2 != null) st2.close();
                                if(con2 != null) con2.close();
                            } catch(Exception e) {
                                // Ignore closing errors
                            }
                        }
                    %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- Footer Section -->
    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <a href="index.jsp" class="footer-logo">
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
                    <li><a href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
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
                <a href="privacy.html">Privacy Policy</a> | 
                <a href="terms.html">Terms of Service</a> | 
                <a href="cookies.html">Cookie Policy</a>
            </p>
            <p>Made with <i class="fas fa-heart" style="color:var(--secondary-color);"></i> for inventory management</p>
        </div>
    </footer>


    <script>
        // Mobile navigation toggle
        const mobileToggle = document.getElementById('mobileToggle');
        const mainNav = document.getElementById('mainNav');
        
        mobileToggle.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            const icon = mobileToggle.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
        });
        
        // View Toggle functionality
        const gridViewBtn = document.getElementById('gridViewBtn');
        const tableViewBtn = document.getElementById('tableViewBtn');
        const gridView = document.getElementById('gridView');
        const tableView = document.getElementById('tableView');

        gridViewBtn.addEventListener('click', () => {
            gridViewBtn.classList.add('active');
            tableViewBtn.classList.remove('active');
            gridView.style.display = 'block';
            tableView.style.display = 'none';
        });

        tableViewBtn.addEventListener('click', () => {
            tableViewBtn.classList.add('active');
            gridViewBtn.classList.remove('active');
            gridView.style.display = 'none';
            tableView.style.display = 'block';
        });

        // Initialize statistics
        window.addEventListener('DOMContentLoaded', () => {
            // Set current year in footer
            document.getElementById('currentYear').textContent = new Date().getFullYear();
        });
        
        // Responsive adjustments
        window.addEventListener('resize', function() {
            if (window.innerWidth > 768) {
                mainNav.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            }
        });
        
        // Button hover effects enhancement
        document.querySelectorAll('.recipe-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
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

        // Add loading state for action buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function(e) {
                if(this.getAttribute('href') === '#') {
                    e.preventDefault();
                    
                    const originalText = this.innerHTML;
                    this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Loading...';
                    this.style.pointerEvents = 'none';
                    
                    setTimeout(() => {
                        this.innerHTML = originalText;
                        this.style.pointerEvents = 'auto';
                    }, 1500);
                }
            });
        });
    </script>
</body>
</html>
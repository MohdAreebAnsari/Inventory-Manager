<%@ page import="java.sql.*" %>
<%@ page import="DB.DBConnection" %>

<!DOCTYPE html>
<html>
    <head>
        <title>My Profile</title>
        <style>
            body{
                background: radial-gradient(circle at top left, #141E30, #243B55);
                font-family: Arial, sans-serif;
                color: #fff;
            }
            .profile-box{
                width: 400px;
                margin: 80px auto;
                padding: 25px;
                background: rgba(255,255,255,0.1);
                border-radius: 12px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.4);
            }
            h2{
                text-align: center;
                color: #ff6f61;
            }
            p{
                font-size: 16px;
                margin: 10px 0;
            }
        </style>
    </head>

    <body>

        <div class="profile-box">
            <h2>My Profile</h2>

            <%
                Integer userId = (Integer) session.getAttribute("userId");

                if (userId == null) {
                    out.println("Please login first");
                    return;
                }

                Connection con = null;
                Statement st = null;
                ResultSet rs = null;

                try {
                    DBConnection db = new DBConnection();
                    con = db.con;
                    st = con.createStatement();

                    rs = st.executeQuery(
                            "SELECT * FROM user WHERE id=" + userId
                    );

                    if (rs.next()) {
            %>

            <p><b>Name:</b> <%= rs.getString("name")%></p>
            <p><b>Email:</b> <%= rs.getString("email")%></p>
            <p><b>User ID:</b> <%= rs.getInt("id")%></p>

            <%
                    } else {
                        out.println("No profile data found");
                    }

                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            %>
        </div>
    </body>
</html>
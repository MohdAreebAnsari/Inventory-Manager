package manage;

import DB.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Princess Sidra
 */

public class registrationservlet extends HttpServlet {

    public void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        try (PrintWriter out = response.getWriter()) {
            DBConnection db = new DBConnection();
            db.pstmt = db.con.prepareStatement("INSERT INTO user(name,email,password) VALUES(?,?,?)");
            db.pstmt.setString(1, name);
            db.pstmt.setString(2, email);
            db.pstmt.setString(3, password);

            int i = db.pstmt.executeUpdate();

            if (i > 0) {
                response.sendRedirect("home.jsp");
            } else {
                out.println("<p style='color:red ; text-align:center;'>Registration Failed</p>");
                RequestDispatcher rd = request.getRequestDispatcher("index.html");
                rd.include(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
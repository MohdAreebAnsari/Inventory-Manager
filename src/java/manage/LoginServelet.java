package manage;

import DB.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Princess Sidra
 */

public class LoginServelet extends HttpServlet {
    
    public void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        try (PrintWriter out = response.getWriter()) 
        {
            //get the email and the password from form
            String email=request.getParameter("email");
            String password=request.getParameter("password");
            DBConnection db = new DBConnection();
            db.pstmt = db.con.prepareStatement("Select * from user where email=? and password=?");
            db.pstmt.setString(1, email);
            db.pstmt.setString(2, password);
            ResultSet rs = db.pstmt.executeQuery();
            if(rs.next())
            {
                //login successful create session
                HttpSession session =request.getSession();
                session.setAttribute("userId",rs.getInt("id"));
                session.setAttribute("userName", rs.getString("name"));
                response.sendRedirect("home.jsp");
                RequestDispatcher rd =request.getRequestDispatcher("login.jsp");
                rd.include(request,response);
            }
            else{
                response.sendRedirect("login.jsp?error=Invalid+Email+or+Password");
            }
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
    }  
}

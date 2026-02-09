package manage;
import DB.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/**
 *
 * @author Areeb
 */
@WebServlet("/deleteproduct")
public class deletestockservlet extends HttpServlet {
    public void service(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        Connection con = null;
        PreparedStatement ps = null;

        try {
            DBConnection db = new DBConnection();
            con = db.con;

            String sql = "DELETE FROM product WHERE id=?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            int i = ps.executeUpdate();
            if(i>0){
                response.sendRedirect("viewstock.jsp"); // go back to view page
            } else {
                response.getWriter().println("Delete failed!");
            }
        } 
        catch(Exception e)
        {
            e.printStackTrace(); 
        }
    }
}
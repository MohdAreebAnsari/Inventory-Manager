package manage;
import DB.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author 
 */

public class editstockservlet extends HttpServlet {
    public void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {
            int id = Integer.parseInt(request.getParameter("id"));
            String product_name = request.getParameter("product_name");
            String Categoryy = request.getParameter("Categoryy");
            String quantity = request.getParameter("quantity");
            String purchase_price = request.getParameter("purchase_price");
            String selling_price = request.getParameter("selling_price");

            DBConnection db = new DBConnection();
            Connection con = db.con;
            PreparedStatement pstmt = con.prepareStatement(
                "UPDATE product SET product_name=?, Categoryy=?, quantity=?, purchase_price=?, selling_price=? WHERE id=?"
            );

            pstmt.setString(1, product_name);
            pstmt.setString(2, Categoryy);
            pstmt.setString(3, quantity);
            pstmt.setString(4, purchase_price);
            pstmt.setString(5, selling_price);
            pstmt.setInt(6, id);
            int i = pstmt.executeUpdate();
            if (i > 0) {
                response.sendRedirect("viewstock.jsp");
            } else {
                out.println("<h3 style='color:red;'>Update Failed!</h3>");
            }
            pstmt.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
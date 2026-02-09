package manage;
import DB.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Sidra
 */
public class rec_conf extends HttpServlet {

    public void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        //session handeling if the user is login or not
        HttpSession session = request.getSession();
        Integer userId =(Integer)session.getAttribute("userId");
        if(userId == null){
            response.sendRedirect("login.jsp");
            return;
        }
        
        //get form data
        String product_name = request.getParameter("product_name");
        String Categoryy = request.getParameter("Categoryy");
        String quantity = request.getParameter("quantity");
        String purchase_price = request.getParameter("purchase_price");
        String selling_price = request.getParameter("selling_price");
                
        try (PrintWriter out = response.getWriter()) 
        {
            DBConnection db = new DBConnection();
            db.pstmt=db.con.prepareStatement("insert into product(product_name,Categoryy,quantity,purchase_price,selling_price) values(?,?,?,?,?)");            
            db.pstmt.setString(1,product_name);
            db.pstmt.setString(2,Categoryy);
            db.pstmt.setString(3,quantity);
            db.pstmt.setString(4,purchase_price);
            db.pstmt.setString(5,selling_price);
            
            
            int i=db.pstmt.executeUpdate();
            if (i>0)
            {
                response.sendRedirect("viewstock.jsp"); //redirects after success
            }
            else
            {
                response.getWriter().println("Failed to add recepie !!");
            }
        }
        catch(Exception e)
        {
            e.printStackTrace();
            response.getWriter().println(e);
        }
    


    }
}
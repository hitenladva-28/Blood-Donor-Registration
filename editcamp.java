import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.sql.*;

@WebServlet("/EditCampServlet")
public class editcamp extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String name = request.getParameter("name").trim();
        String date = request.getParameter("date");
        String address = request.getParameter("address").trim();

        try {
            int id = Integer.parseInt(idStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/blood_donation", "root", ""
            );

            String sql = "UPDATE camp SET name=?, date=?, address=? WHERE id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, date);
            pst.setString(3, address);
            pst.setInt(4, id);

            int rowsUpdated = pst.executeUpdate();

            pst.close();
            conn.close();

            if (rowsUpdated > 0) {
                response.sendRedirect("editcamp.jsp"); 
            } else {
                response.getWriter().println("Update failed! Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
